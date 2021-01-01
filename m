From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feed2mail: init at 2020-03-10
Date: Fri, 01 Jan 2021 02:39:48 +0000
Message-ID: <82268.rc550721589@nixpkgs.nixlore.dev>
In-Reply-To: <82268.rc549852939@nixpkgs.nixlore.dev>
References: <82268@nixpkgs.nixlore.dev> <82268.rc549852939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82268#discussion_r550721589
X-GitHub-Login: SuperSandro2000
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

Packages shouldn't require any config to build.
