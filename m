From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia: init at 2.1_beta5
Date: Fri, 04 Oct 2019 22:14:45 +0000
Message-ID: <70389.rc331703697@nixpkgs.nixlore.dev>
In-Reply-To: <70389@nixpkgs.nixlore.dev>
References: <70389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70389#discussion_r331703697
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/essentia/default.nix b/pkgs/development/libraries/essentia/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    owner = "MTG";
> +    repo = "essentia";
> +    rev = "v${version}";
> +    sha256 = "0ig267wfxry2rjpij4fypf2zk7f59jd0n23l3807igbn2cmkgz4w";
> +  };
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/MTG/essentia/pull/915.patch";

Please make sure to add a comment (eg. `Make waf use ${PREFIX} to install examples` - the title of your pull request) about what this patch does because it's not clear from the filename.
