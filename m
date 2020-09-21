From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-rime: Init at 1.4.0
Date: Mon, 21 Sep 2020 06:59:36 +0000
Message-ID: <77877.rc491826378@nixpkgs.nixlore.dev>
In-Reply-To: <77877.patch.9eb7233fae30@nixpkgs.nixlore.dev>
References: <77877@nixpkgs.nixlore.dev> <77877.patch.9eb7233fae30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77877#discussion_r491826378
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    isIbusEngine = true;
> +    homepage = https://github.com/rime/ibus-rime;
> +    downloadPage = https://github.com/rime/ibus-rime/releases;
> +    description = "【中州韻】Rime for Linux/IBus";
> +    license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.

Opened https://github.com/rime/ibus-rime/issues/107
