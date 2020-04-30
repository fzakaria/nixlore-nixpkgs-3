From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: add gtk3 and glib setup hooks
Date: Thu, 30 Apr 2020 16:39:01 +0000
Message-ID: <86281.rc418143330@nixpkgs.nixlore.dev>
In-Reply-To: <86281.patch.c20c1f270528@nixpkgs.nixlore.dev>
References: <86281@nixpkgs.nixlore.dev> <86281.patch.c20c1f270528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86281#discussion_r418143330
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -42,6 +42,7 @@ in buildPythonApplication rec {
>  
>    nativeBuildInputs = [ wrapGAppsHook ];
>    buildInputs = [
> +    gtk3 glib

I'm seeing this is `buildPythonApplication`.
You need to use `strictDeps = false` for the setup hook to work, since it's default on in this deriver.
