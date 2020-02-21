From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env fails in chroot if nix.useSandbox = true
Date: Fri, 21 Feb 2020 20:58:16 +0000
Message-ID: <53576.c589832228@nixpkgs.nixlore.dev>
In-Reply-To: <53576@nixpkgs.nixlore.dev>
References: <53576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53576#issuecomment-589832228
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux supports nested chroots, and they work fine in NixOS on x86_64-linux:
```
# static_bash="$(nix-build '<nixpkgs>' -A pkgsStatic.bashInteractive)/bin/bash"
# static_chroot="$(nix-build '<nixpkgs>' -A pkgsStatic.coreutils)/bin/chroot"
# mkdir -p 1/2/3/4/5
# cp "$static_bash" "$static_chroot" 1/2/3/4/5

# 1/2/3/4/5/chroot 1 2/3/4/5/bash
# pwd
/
# echo *
2

# 2/3/4/5/chroot 2 3/4/5/bash
# pwd
/
# echo *
3

# 3/4/5/chroot 3 4/5/bash
# pwd
/
# echo *
4

# 4/5/chroot 4 5/bash
# pwd /
/
# echo *
5

# 5/chroot 5 /bash
# pwd
/
# echo *
bash chroot
```
