From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feed2mail: init at 2020-03-10
Date: Fri, 01 Jan 2021 02:52:05 +0000
Message-ID: <82268.rc550722367@nixpkgs.nixlore.dev>
In-Reply-To: <82268.rc549852939@nixpkgs.nixlore.dev>
References: <82268@nixpkgs.nixlore.dev> <82268.rc549852939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82268#discussion_r550722367
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/feed2mail/default.nix b/pkgs/tools/misc/feed2mail/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, lib, python2Packages, fetchFromGitHub,
> +configurationString ? null
> +}:
> +
> +
> +assert lib.asserts.assertMsg ( configurationString != null )
> +  "You need to pass a configuration string to the feed2mail  package";

Yeah, this is why I am suggesting setting a default config, so at least the package could build without any change from user.

However, there are other packages have config files that are meant to be passed during build, i.e.: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/dwm/default.nix#L24-L25
