From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pandoc-crossref can't be built, since it requires pandoc < 2.5, and nixpkgs pandoc is 2.5
Date: Tue, 15 Jan 2019 20:09:51 +0000
Message-ID: <53998.c454533392@nixpkgs.nixlore.dev>
In-Reply-To: <53998@nixpkgs.nixlore.dev>
References: <53998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53998#issuecomment-454533392
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like [upstream](https://github.com/lierdakil/pandoc-crossref/blob/c3d7d6a87fa81d44a41e8bd0d89e8b18ada6f625/package.yaml#L21) does not support pandoc 2.5. Could you try adding `pandoc-crossref = doJailbreak super.pandoc-crossref` to `pkgs/development/haskell-modules/configuration-common.nix`? (The old `dontCheck` entry will need to be replaced or merged into this one.) Additionally, could you open an issue or pull request upstream?
