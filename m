From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: have dynamic linker warn when loading library outside of nix store
Date: Wed, 09 Dec 2015 06:26:30 +0000
Message-ID: <1731.c163124190@nixpkgs.nixlore.dev>
In-Reply-To: <1731@nixpkgs.nixlore.dev>
References: <1731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1731#issuecomment-163124190
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can trace the libraries that are loaded with `LD_DEBUG=reloc <cmd>`, which does indeed write to stderr. Someone could further extend this by adding a `LD_DEBUG=nixos` type, but it seems like little benefit would be gained; NixOS already has obvious impurities, such as `/run/opengl-driver`, so filtering would be better off as a post-processing step.
