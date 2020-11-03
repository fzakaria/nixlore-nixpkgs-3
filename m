From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Tue, 03 Nov 2020 13:38:11 +0000
Message-ID: <79303.c721120185@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-721120185
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>(Also, if we followed your argument all the way through, we might as well get rid of `buildInputs`, the `pkgconfig` hook and so on, and sneak _all_ the dependencies past the build systems whose job it is to manage them.)

Not buildInputs, because the main thing it does is setting NIX_CFLAGS_COMPILE and NIX_LDFLAGS. Which it ususally does correctly and it is enough, but some build systems fail at noticing the dependencies are already available and need pkgconfig hooks.
