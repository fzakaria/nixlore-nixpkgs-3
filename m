From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weechat fails to build on OS X
Date: Fri, 30 Oct 2015 09:33:14 +0000
Message-ID: <9156.c152472353@nixpkgs.nixlore.dev>
In-Reply-To: <9156@nixpkgs.nixlore.dev>
References: <9156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9156#issuecomment-152472353
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be fixed in master.  Could you check  again with a current clone of nixpkgs and Nix HEAD?  

To install Nix HEAD:

```
git clone https://github.com/NixOS/nix
cd nix
nix-env -f release.nix -iA build.x86_64-darwin --option build-use-chroot false
```

Also, you should set

```
build-use-chroot = true
```

in `/etc/nix/nix.conf`

Instructions for working from a clone here: 
https://nixos.org/wiki/Nix_on_OS_X
