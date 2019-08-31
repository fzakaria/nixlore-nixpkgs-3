From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusk: init at v0.23.0
Date: Sat, 31 Aug 2019 01:35:07 +0000
Message-ID: <66710.rc319706643@nixpkgs.nixlore.dev>
In-Reply-To: <66710.patch.0dd8ee7d0cba@nixpkgs.nixlore.dev>
References: <66710@nixpkgs.nixlore.dev> <66710.patch.0dd8ee7d0cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66710#discussion_r319706643
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/tusk/default.nix b/pkgs/applications/office/tusk/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  multiPkgs = null; # no 32bit needed
> +  extraPkgs = appimageTools.defaultFhsEnvArgs.multiPkgs;
> +  extraInstallCommands = "mv $out/bin/{${name},${pname}}";
> +
> +  meta = with lib; {
> +    description = "Refined Evernote desktop app";
> +    longDescription = ''
> +    Tusk is an unofficial, featureful, open source, community-driven, free Evernote app used by people in more than 140 countries. Tusk is indicated by Evernote as an alternative client for Linux environments trusted by the open source community.

Please keep indentation consistent. In this specific case you should add 2 spaces.
