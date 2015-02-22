From: "davidrusu" <davidrusu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -i python2 python3 failed due to bin/2to3
Date: Sun, 22 Feb 2015 14:10:08 +0000
Message-ID: <4860.c75437067@nixpkgs.nixlore.dev>
In-Reply-To: <4860@nixpkgs.nixlore.dev>
References: <4860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4860#issuecomment-75437067
X-GitHub-Login: davidrusu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still seems to be an issue, I'm on nixos-unstable

```
nix-env -i python python3
```

will output 

```
warning: name collision in input Nix expressions, skipping ‘/home/davidrusu/.nix-defexpr/channels_root/nixos’
installing ‘python-2.7.9’
installing ‘python3-3.4.2’
building path(s) ‘/nix/store/pz8nf5wj5g99pqggzd1a7smg9s0x6jcl-user-environment’
Wide character in die at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 79.
collision between ‘/nix/store/fr93lnaldy64gyzac84i2yh2sr20vf88-python3-3.4.2/bin/2to3’ and ‘/nix/store/3hh47zrg4in1if07yhqdl8803xscw78l-python-2.7.9/bin/2to3’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/41rpm21mvhr5axrckkyr62mfj5mabdy7-user-environment.drv’ failed with exit code 255
error: build of ‘/nix/store/41rpm21mvhr5axrckkyr62mfj5mabdy7-user-environment.drv’ failed
```

Please reopen issue
