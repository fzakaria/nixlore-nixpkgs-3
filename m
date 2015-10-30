From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [emacs-24.5-mac-5.9] Error building on OS X El Capitan
Date: Fri, 30 Oct 2015 09:30:24 +0000
Message-ID: <9329.c152470997@nixpkgs.nixlore.dev>
In-Reply-To: <9329@nixpkgs.nixlore.dev>
References: <9329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9329#issuecomment-152470997
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you check this again with a current clone of nixpkgs and Nix HEAD?  

Both `emacs` and `emacs24Macport` should build with 10.11.  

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

Instructions for working from a clone, updates, and more info on troubleshooting here: 
https://nixos.org/wiki/Nix_on_OS_X
