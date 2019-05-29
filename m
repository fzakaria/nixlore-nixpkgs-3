From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: extraConfig, allowing extra git configuration.
Date: Wed, 29 May 2019 14:03:38 +0000
Message-ID: <49569.rc288584064@nixpkgs.nixlore.dev>
In-Reply-To: <49569.patch.7949fefba798@nixpkgs.nixlore.dev>
References: <49569@nixpkgs.nixlore.dev> <49569.patch.7949fefba798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49569#discussion_r288584064
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -20,6 +20,8 @@ in
>    # successfully. This can do things like check or transform the file.
>    postFetch ? ""
>  , preferLocalBuild ? true
> +, # Extra configuration appended to the repo's local configuration file.
> +  extraConfig ? ""

`extraConfig` is a bit vague. Perhaps `extraGitConfig` would be better?
