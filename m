From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ibus-engines.rime
Date: Tue, 01 Dec 2020 10:31:11 +0000
Message-ID: <87735.rc533295171@nixpkgs.nixlore.dev>
In-Reply-To: <87735.patch.a23830fb970f@nixpkgs.nixlore.dev>
References: <87735@nixpkgs.nixlore.dev> <87735.patch.a23830fb970f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87735#discussion_r533295171
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +       --replace '/usr' $out
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    isIbusEngine = true;
> +    description = "Rime input method engine for IBus";
> +    homepage = "https://rime.im/";
> +    license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
