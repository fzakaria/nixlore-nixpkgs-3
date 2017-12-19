From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: Different versions of text from transitive package from Turtle vs direct use
Date: Tue, 19 Dec 2017 14:57:32 +0000
Message-ID: <32837.c352782090@nixpkgs.nixlore.dev>
In-Reply-To: <32837@nixpkgs.nixlore.dev>
References: <32837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32837#issuecomment-352782090
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it. Though I have no idea where does the other text come from, `nix-store --query --tree $(nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz -E 'with import <nixpkgs> {}; ghc.withPackages (p: with p; [ text turtle ])')` only lists a single one.
