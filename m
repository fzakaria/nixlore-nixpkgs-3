From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Fri, 17 Aug 2018 13:41:35 +0000
Message-ID: <43133.rc210912554@nixpkgs.nixlore.dev>
In-Reply-To: <43133.patch.923e2af1d497@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.patch.923e2af1d497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r210912554
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12464,6 +12466,17 @@ with pkgs;
> [...]
> +
> +  gsignondPlugins = {
> +    sasl = callPackage ../development/libraries/gsignond/plugins/sasl.nix { };
> +    oauth = callPackage ../development/libraries/gsignond/plugins/oauth.nix { };
> +  };
> +
> +  gsignond-with-plugins = callPackage ../development/libraries/gsignond/wrapper.nix {
> +    plugins = null;

Why not leave this implicit?
