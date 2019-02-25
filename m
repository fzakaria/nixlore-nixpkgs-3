From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] candle: init at 1.1
Date: Mon, 25 Feb 2019 06:08:18 +0000
Message-ID: <56328.rc259685994@nixpkgs.nixlore.dev>
In-Reply-To: <56328.patch.7b5318f06507@nixpkgs.nixlore.dev>
References: <56328@nixpkgs.nixlore.dev> <56328.patch.7b5318f06507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56328#discussion_r259685994
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/candle/default.nix b/pkgs/applications/misc/candle/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  buildInputs = [ qtbase qtserialport ];
> +
> +  meta = with stdenv.lib; {
> +    description = "GRBL controller application with G-Code visualizer written in Qt";
> +    homepage = https://github.com/Denvi/Candle;
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.matti-kariluoma ];

```
maintainers = with maintainers; [ matti-kariluoma ];
```
Less duplication when other maintainers join.
