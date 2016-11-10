From: "grp" <grp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 04:38:14 +0000
Message-ID: <16540.rc87327688@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87327688
X-GitHub-Login: grp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/platform.nix b/pkgs/development/tools/xcbuild/platform.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, sdk, writeText, platformName, xcbuild }:
> +
> +let
> +
> +  Info = {
> +    CFBundleIdentifier = platformName;
> +    Type = "Platform";
> +  };

It's probably a good idea to set a `Name = "macosx";` or something here. Some code in xcbuild may rely on that being non-empty, IIRC.

(I noticed because a few of the other commits are referencing a directory `Release-`, which is special cased to just `Release` when the platform name is `macosx`.)
