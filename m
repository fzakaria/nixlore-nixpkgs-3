From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Sat, 01 Jul 2017 04:53:32 +0000
Message-ID: <27006.rc125154611@nixpkgs.nixlore.dev>
In-Reply-To: <27006.rc125154467@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev> <27006.rc125154467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#discussion_r125154611
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/scyther/default.nix b/pkgs/applications/science/programming/scyther/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +in
> +  buildEnv {
> +    name = "scyther-${version}";
> +
> +    paths = [ cli ] ++ lib.optional includeGUI gui;
> +    pathsToLink = ["/bin"];
> +
> +    postBuild = if includeGUI then ''

And if I always copied them from source they would be duplicated in the case of `includeGUI = true`
