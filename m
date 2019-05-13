From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: 4.6.2 -> 4.9.0
Date: Mon, 13 May 2019 11:23:59 +0000
Message-ID: <61448.rc283299727@nixpkgs.nixlore.dev>
In-Reply-To: <61448.patch.931eccceadc8@nixpkgs.nixlore.dev>
References: <61448@nixpkgs.nixlore.dev> <61448.patch.931eccceadc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61448#discussion_r283299727
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
> @@ -6,8 +6,8 @@
>  with stdenv.lib;
>  
>  let
> -  baseVersion = "4.6";

It might make sense to do what GNOME packages do: define a single version attribute and split it where needed. It will allow us to us `update-source-version` program.

https://github.com/NixOS/nixpkgs/blob/14850326865cda14d314c85942851c30774916f9/pkgs/development/libraries/libdazzle/default.nix#L15
