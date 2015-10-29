From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use proper SDK and command-line tools on OS X 10.11
Date: Thu, 29 Oct 2015 03:34:39 +0000
Message-ID: <9809.c152064571@nixpkgs.nixlore.dev>
In-Reply-To: <9809@nixpkgs.nixlore.dev>
References: <9809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9809#issuecomment-152064571
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would use Nix HEAD:

```
git clone https://github.com/NixOS/nix
cd nix
nix-env -f release.nix -iA build.x86_64-darwin --option build-use-chroot false
```

and set 

```
build-use-chroot = true
```

in `/etc/nix/nix.conf`

And yes, I would use a clone of nixpkgs, as suggested in the [wiki](https://nixos.org/wiki/Nix_on_OS_X)
