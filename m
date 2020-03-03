From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Tue, 03 Mar 2020 22:52:12 +0000
Message-ID: <80812.rc387343391@nixpkgs.nixlore.dev>
In-Reply-To: <80812.patch.b03bf779aee3@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev> <80812.patch.b03bf779aee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#discussion_r387343391
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/connman.nix b/pkgs/tools/networking/connman/connman.nix
> @@ -125,15 +120,15 @@ stdenv.mkDerivation rec {
>      ++ optionals (!enableClient) [ "--disable-client" ]
>      ++ optionals (!enableDatafiles) [ "--disable-datafiles" ]
>      ++ optionals (enableOpenconnect) [
> -      "--enable-openconnect=builtin"

What's the reason for switching from builtin to plugin?
