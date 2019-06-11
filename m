From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restoring OpenCL support in Mesa
Date: Tue, 11 Jun 2019 19:10:19 +0000
Message-ID: <62933.c500981904@nixpkgs.nixlore.dev>
In-Reply-To: <62933@nixpkgs.nixlore.dev>
References: <62933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62933#issuecomment-500981904
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @athas Hacky way: `NIX_CFLAGS_COMPILE = [ "-UPIPE_SEARCH_DIR" "-DPIPE_SEARCH_DIR=\"${placeholder "drivers"}/lib/gallium-pipe\"" ];`

Thanks, this works, and everything seems to resolve now.  Unfortunately. trying to runtime-compile any OpenCL kernel fails with a dubious error:

```
Intrinsic has incorrect return type!
i8 addrspace(2)* ()* @llvm.amdgcn.dispatch.ptr
```

I'll see if I can figure out what's going on.
