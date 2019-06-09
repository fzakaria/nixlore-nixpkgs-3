From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sensu-go: init at 5.9.0
Date: Sun, 09 Jun 2019 12:55:07 +0000
Message-ID: <62880.rc291836461@nixpkgs.nixlore.dev>
In-Reply-To: <62880.patch.a756a69ce4a0@nixpkgs.nixlore.dev>
References: <62880@nixpkgs.nixlore.dev> <62880.patch.a756a69ce4a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62880#discussion_r291836461
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/sensu-go/default.nix b/pkgs/servers/monitoring/sensu-go/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      src = fetchFromGitHub {
> +        owner = "sensu";
> +        repo = "sensu-go";
> +        rev = version;
> +        sha256 = "1rivnq7m4p44zz1fl46j06aakb0yjsjb3mjqyfq4r0235xr01ajw";
> +      };
> +
> +      goDeps = ./deps.nix;

upstream vendorizes its dependencies, hence `goDeps` is not needed.
Besides that, LGTM
