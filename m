From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Thu, 08 Sep 2016 15:17:57 +0000
Message-ID: <18386.c245632551@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-245632551
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:warning: I've discovered a Hydra build job that used to pass and would be broken by now by pull request:

```
nix-build pkgs/top-level/release-cross.nix -A bootstrapTools.armv7l
error: attribute ‘crossDrv’ missing, at /home/david/nixpkgs/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix:89:22
```

(That error happens on my branch but not on d4eac0278ca188aa236b6a7f0fbb15f8ee4273d0.)

I will need some time to look into that and make it pass again.  You can still merge my pull request in the mean time if you want, but be warned that it might break some things that people use.
