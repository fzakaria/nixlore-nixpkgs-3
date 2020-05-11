From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.scikitlearn: 0.21.3 -> 0.22.2.post1
Date: Mon, 11 May 2020 00:02:36 +0000
Message-ID: <87527.rc422720412@nixpkgs.nixlore.dev>
In-Reply-To: <87527.patch.cd45ab076dcd@nixpkgs.nixlore.dev>
References: <87527@nixpkgs.nixlore.dev> <87527.patch.cd45ab076dcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87527#discussion_r422720412
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikitlearn/default.nix b/pkgs/development/python-modules/scikitlearn/default.nix
> @@ -61,6 +52,12 @@ buildPythonPackage rec {
> [...]
>    meta = with stdenv.lib; {
>      description = "A set of python modules for machine learning and data mining";
> +    changelog = let
> +      major = versions.major version;
> +      minor = versions.minor version;
> +      dashVer = replaceChars ["."] ["-"] version;
> +    in
> +      "https://scikit-learn.org/stable/whats_new/v${major}.${minor}.html#version-${dashVer}";

This is great.  I'm going to update the `nixpkgs-update` bot to drop a link to `meta.description` in the PR description if it exists, btw:

https://github.com/ryantm/nixpkgs-update/pull/200

I spent a lot of time looking for release notes when reviewing PRs, so it'll be good to have it a little more streamlined!
