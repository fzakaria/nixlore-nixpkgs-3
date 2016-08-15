From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combine: use your own packages
Date: Mon, 15 Aug 2016 20:23:19 +0000
Message-ID: <17748.c239917524@nixpkgs.nixlore.dev>
In-Reply-To: <17748@nixpkgs.nixlore.dev>
References: <17748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17748#issuecomment-239917524
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's simple. It doesn't seem like you need a function for it but rather documentation:
- You need the `pkgs` attribute that's a list of individual derivations, including any desired transitive dependencies, IIRC.
- Each of those have `pname, tlType, version` but those are only required for `pkgFilter` that you can override to use whatever you like.
- All the derivations need to contain the "texmf" contents directly in "$out".
