From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trenchbroom: init at 2019.6
Date: Mon, 06 Jan 2020 13:12:42 +0000
Message-ID: <76607.rc363287165@nixpkgs.nixlore.dev>
In-Reply-To: <76607.patch.9a129f47430a@nixpkgs.nixlore.dev>
References: <76607@nixpkgs.nixlore.dev> <76607.patch.9a129f47430a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76607#discussion_r363287165
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/trenchbroom/default.nix b/pkgs/applications/misc/trenchbroom/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  cmakeFlags = [ "-DwxWidgets_PREFIX=${wxGTK31}" ];
> +  hardeningDisable = [ "format" ];
> +
> +  postInstall = "mkdir $out/share/applications; ln -s ../TrenchBroom/trenchbroom.desktop $out/share/applications";
> +
> +  meta = with stdenv.lib; {
> +    description = "TrenchBroom is a modern cross-platform level editor for Quake-engine based games";
> +    homepage = http://kristianduske.com/trenchbroom;

Please quote the URL https://github.com/NixOS/rfcs/pull/45
