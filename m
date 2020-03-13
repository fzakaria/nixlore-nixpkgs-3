From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundtracker: init at 1.0.0.1
Date: Fri, 13 Mar 2020 13:21:04 +0000
Message-ID: <82057.rc392222590@nixpkgs.nixlore.dev>
In-Reply-To: <82057.rc391757638@nixpkgs.nixlore.dev>
References: <82057@nixpkgs.nixlore.dev> <82057.rc391757638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82057#discussion_r392222590
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundtracker/default.nix b/pkgs/applications/audio/soundtracker/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, gtk2
> +, alsaLib
> +, SDL
> +, jack2
> +, goocanvas # graphical envelope editing
> +}:
> +
> +with stdenv.lib; stdenv.mkDerivation rec {

Tested without this change. This should work (untested):

```suggestion
let inherit (stdenv.lib) optionals; in

stdenv.mkDerivation rec {
```
