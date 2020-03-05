From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goattracker: init at 2.75
Date: Thu, 05 Mar 2020 12:52:42 +0000
Message-ID: <81025.rc388273782@nixpkgs.nixlore.dev>
In-Reply-To: <81025.patch.a0174b4e2f35@nixpkgs.nixlore.dev>
References: <81025@nixpkgs.nixlore.dev> <81025.patch.a0174b4e2f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81025#discussion_r388273782
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/goattracker/default.nix b/pkgs/applications/audio/goattracker/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    ${desktopItem.buildCommand}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A crossplatform music editor for creating Commodore 64 music. Uses reSID library by Dag Lem and supports alternatively HardSID & CatWeasel devices";
> +    homepage = "https://cadaver.github.io/tools.html";
> +    downloadPage = "https://sourceforge.net/projects/goattracker2/";
> +    license = licenses.gpl2Plus;

The internal assembler (`goattrk2/src/asm/expr.h`) has different licensing text than the main GPL2+ copy (`goattrk2/copying`). I'm unsure if they're actually compatible (at the very least, different wording about commercial use).
Maybe you can give it a read too - You can ignore this comment if you think they are.
