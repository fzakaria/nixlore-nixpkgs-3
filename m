From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig ignoring fonts installed with nix-env
Date: Tue, 09 Jan 2018 16:01:31 +0000
Message-ID: <8318.c356327657@nixpkgs.nixlore.dev>
In-Reply-To: <8318@nixpkgs.nixlore.dev>
References: <8318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8318#issuecomment-356327657
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm non-root on a non-NixOS system trying to view pdfs that stem from Microsoft office.
I could finally properly view the pdfs via:
```
nix-env -iA nixpkgs.corefonts
```
 and symlinking the fonts to `~/.local/share/fonts` via:
 ```
ln -sf ~/.nix-profile/share/fonts/ ~/.local/share/fonts/nix-fonts
```
