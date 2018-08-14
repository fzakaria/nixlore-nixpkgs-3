From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Adding new package: Wavebox
Date: Tue, 14 Aug 2018 10:56:12 +0000
Message-ID: <45021.rc209909092@nixpkgs.nixlore.dev>
In-Reply-To: <45021.patch.35a7d97589af@nixpkgs.nixlore.dev>
References: <45021@nixpkgs.nixlore.dev> <45021.patch.35a7d97589af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45021#discussion_r209909092
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    paxmark m $out/opt/wavebox/Wavebox-linux-x64/Wavebox
> +    wrapProgram $out/opt/wavebox/Wavebox-linux-x64/Wavebox --prefix PATH : ${xdg_utils}/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Wavebox messaging application";
> +    homepage = https://wavebox.io;
> +    license = licenses.free;

This should be `licenses.mpl20`
