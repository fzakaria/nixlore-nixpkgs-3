From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Mon, 21 Aug 2017 13:54:25 +0000
Message-ID: <9415.c323749354@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-323749354
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting:
````
LIBGL_DRIVERS_PATH=$(nix-build --no-out-link -A mesa_drivers)/lib/dri
LD_LIBRARY_PATH=$(nix-build --no-out-link -A mesa_noglu)/lib
````

should work (assuming no proprietary GPU drivers) without touching `/run`.
