From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbot: init at 9d686ee70c6b2073da626fa08e38a8e988b5c5b4
Date: Thu, 12 Jan 2017 12:32:12 +0000
Message-ID: <21809.rc95781402@nixpkgs.nixlore.dev>
In-Reply-To: <21809.patch.b86b40d5d66d@nixpkgs.nixlore.dev>
References: <21809@nixpkgs.nixlore.dev> <21809.patch.b86b40d5d66d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21809#discussion_r95781402
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sbot/default.nix b/pkgs/applications/networking/sbot/default.nix
> @@ -0,0 +1,738 @@
> [...]
> +	np = nodePackages.override {
> +		generated = ./generated.nix;
> +	};
> +in
> +
> +np.buildNodePackage rec {
> +	version = "9.4.2";
> +  name = "sbot-${version}";

Couple things,

1. you're actually doing `init at 9.4.2` -- can you update the commit message?
2. can you dedent `version` back to the normal level here?
