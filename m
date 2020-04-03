From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Fri, 03 Apr 2020 14:06:03 +0000
Message-ID: <84189.rc403030143@nixpkgs.nixlore.dev>
In-Reply-To: <84189.rc403028516@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev> <84189.rc403028516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#discussion_r403030143
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -0,0 +1,175 @@
> [...]
> +
> +  nodeHeaders = fetchurl {
> +    url = "https://nodejs.org/download/release/v${nodejs.version}/node-v${nodejs.version}-headers.tar.gz";
> +    sha256 = "16f20ya3ys6w5w6y6l4536f7jrgk4gz46bf71w1r1xxb26a54m32";
> +  };
> +
> +  patchedPackages = stdenv.mkDerivation (fetchedGithub ./peertube.json // rec {
> +    patches = if ldap then [ ./ldap.patch ././yarn_fix_bluebird_ldap.patch ] else [ ./yarn_fix_bluebird.patch ];

I agree.
