From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arm64: no go (golang is not supported)
Date: Thu, 28 Sep 2017 12:57:46 +0000
Message-ID: <24878.c332828039@nixpkgs.nixlore.dev>
In-Reply-To: <24878@nixpkgs.nixlore.dev>
References: <24878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24878#issuecomment-332828039
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fdietze Could you try with `else if stdenv.isAarch64 then "arm64"` on the line before `throw "Unsupported system"` in `pkgs/development/compilers/go/1.9.nix`?
