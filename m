From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Fri, 25 May 2018 08:46:27 +0000
Message-ID: <41009.rc190828776@nixpkgs.nixlore.dev>
In-Reply-To: <41009.rc190489125@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev> <41009.rc190489125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#discussion_r190828776
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/mist.nix b/pkgs/applications/altcoins/mist.nix
> @@ -56,7 +56,7 @@ let
>    };
>  in
>  buildFHSUserEnv {
> -  name = "mist";
> +  inherit name;

Yes we should do a suffix here. Something like "mist-wrapper"?
