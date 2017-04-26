From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a fake uname implementation to the Linux stdenv (that returns hardcoded values)
Date: Wed, 26 Apr 2017 17:56:43 +0000
Message-ID: <25240.c297491612@nixpkgs.nixlore.dev>
In-Reply-To: <25240@nixpkgs.nixlore.dev>
References: <25240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25240#issuecomment-297491612
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg: Well, you can via `SECCOMP_RET_TRAP` and `SECCOMP_RET_TRACE`, but that will be complicated as well, is very architecture specific and isn't supported by libseccomp.

For example this was my WIP handler for rewriting the `stat`-family of syscalls:
```c++
void rewriteStatHandler(int signo, siginfo_t *si, void *ctx) {
    ucontext_t *uc = reinterpret_cast<ucontext_t*>(ctx);

    if (signo != SIGSYS || si->si_code != SYS_SECCOMP || !uc)
        throw SysError("unexpected SIGSYS triggered");

    if (si->si_arch == SCMP_ARCH_X86_64) {
        long ret = syscall(si->si_syscall,
                           uc->uc_mcontext.gregs[REG_RDI],
                           uc->uc_mcontext.gregs[REG_RSI]);
        uc->uc_mcontext.gregs[REG_RAX] = ret;
        if (ret != 0) return;
        struct stat st;
        memcpy(&st, &uc->uc_mcontext.gregs[REG_RSI], sizeof(st));
        st.st_uid = 0;
        st.st_gid = 0;
        uc->uc_mcontext.gregs[REG_RSI] = reinterpret_cast<greg_t>(&st);
    }
}
```
So you can change any register with this, but because you're working on register-level you're also highly architecture dependant.

Another reason why it's probably not a good idea is that seccomp also comes with a bit of [overhead](https://wiki.tizen.org/wiki/Security:Seccomp#Performance_Analysis).
