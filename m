From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regressions due to patchelf: 0.9 -> 0.10
Date: Wed, 03 Jun 2020 19:21:11 +0000
Message-ID: <69213.c638409134@nixpkgs.nixlore.dev>
In-Reply-To: <69213@nixpkgs.nixlore.dev>
References: <69213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69213#issuecomment-638409134
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat nice, let's hope this works out!

IMHO, while we do that, we should also rename `patchelf/unstable.nix` to `patchelf/default.nix` and replace all usages of `patchelfUnstable` with `patchelf` - these were all hacks that wanted >= patchelf 0.10, features, and we can remove all this.
