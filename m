From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] linux_*_hardened: use linux-hardened patch set
Date: Thu, 16 Apr 2020 13:06:24 +0000
Message-ID: <84522.c614640601@nixpkgs.nixlore.dev>
In-Reply-To: <84522@nixpkgs.nixlore.dev>
References: <84522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84522#issuecomment-614640601
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin 



> To save foregoing sandboxing opportunities need use `security.allowUserNamespaces = false;` ?

The trade-off is:

**User namespaces disabled**
* `security.allowUserNamespaces = false`
* Current hardened profile default.
* A UID is a UID, root is root is UID 0.
* Only root can use `chroot(2)`, `clone(2)` with `CLONE_NEW{NS,IPC,PID,...}`, and other sandboxing calls.
* Hence, an unprivileged process like your web server or browser cannot effectively sandbox processes without a setuid/`CAP_SYS_ADMIN` helper.
* Lowest kernel attack surface: only real system root is ever uid 0 so you don't have to worry about bugs in the kernel getting it confused and incorrectly giving unprivileged processes access to things they shouldn't have.

**User namespaces enabled for all processes**
* `security.allowUserNamespaces = true`, (if using linux-hardened kernel:) `boot.kernel.sysctl."kernel.unprivileged_userns_clone" = true`
* The Linux upstream default.
* Greater complexity and attack surface: kernel code has to be aware of user namespaces, there's an elaborate UID remapping scheme, ...
* Lets pretty much any unprivileged process create a child with a new user namespace, which it has namespace-level root privileges in.
* These root privileges aren't *meant* to let you do anything that actual root can, but there have been local privilege escalation vulnerabilities with it in the past, although not recently to my knowledge.
* However, as a consequence, it means that ordinary processes can set up much stronger defence-in-depth sandboxing and privilege separation mechanisms.
* Used by default by browsers, and presumably some part of your nginx/PHP-FPM/RoundCube/... configuration.
* This leads to greater security when using for sandboxing than even setuid sandboxing helpers, because an exploit in the sandboxing code is much less likely to lead you to system-wide root. (Of course, this assumes you trust user namespaces to some degree.)

**User namespaces enabled only for root**
* `security.allowUserNamespaces = true`, `boot.kernel.sysctl."kernel.unprivileged_userns_clone" = false`
* The hardened profile default with this PR.
* Not possible with upstream Linux, only with linux-hardened or distro patches (Debian, Arch, ...).
* Allows privileged processes like nix-daemon to use user namespaces as part of a sandboxing strategy without giving "fake root" to anyone who doesn't already have real root.
* Note that privileged processes don't require `CLONE_NEWUSER` to sandbox things because they already have privileges to call `chroot(2)`, etc., but it still allows for greater isolation between system and sandbox users and means that an escalation to root within the sandbox doesn't necessarily immediately give you root on the system.

I hope this helps; unfortunately there's no simple one-size-fits-all answer here. To paint with an overly broad brush, Linux upstream thinks unprivileged user namespaces are fine, some people at least thought in the past that they're a security catastrophe that will lead to a long tail of local privilege escalation bugs for years to come; I think the truth is somewhere in between. Regardless, they're part of the established Linux kernel API now, so they're here to stay and security-focused software will exploit them for their own hardening purposes, as you're seeing here.

Personally, I run with unprivileged userns enabled, but would consider turning it off for an especially hardened server configuration where I know none of the software requires it for sandboxing; yours seems to benefit from it, so I would leave it on. The hardened profile leans towards reducing the kernel attack surface above all else, but I think there's an argument to be made that unprivileged userns is increasingly becoming a security feature and depriving userland programs of it by default might not be the right decision. (Hence why I'd personally like a separate `CAP_*` for it, to at least reduce the programs that have a chance to expose kernel root escalation holes.)
