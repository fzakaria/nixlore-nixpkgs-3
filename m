From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] horizon: 20190716 -> 1.0.0
Date: Sat, 23 Mar 2019 06:09:50 +0000
Message-ID: <56497.rc268383859@nixpkgs.nixlore.dev>
In-Reply-To: <56497.patch.3107ec755bf2@nixpkgs.nixlore.dev>
References: <56497@nixpkgs.nixlore.dev> <56497.patch.3107ec755bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56497#discussion_r268383859
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +	src = fetchFromGitHub {
> +		owner = "carrotIndustries";
> +		repo = "horizon";
> +		rev = "810fc8d1f59096ba3e1aac9d4b2187b1010b202a";
> +		sha256 = "0qxw3vsbf9cg6b3pp3z1k2fjl8xrnjdr2gcncnr5jzd1mix6yd4y";
> +	};
> +
> +	# Version in specific format, created by: "git log -1 --pretty="format:%h %ci %s"

Updating this by hand seems like it'd get annoying after a while. What about just taking part of `src.rev` or does it have to have that format? Or at least use git within the build to produce the thing.

Also note that overriding `patchPhase` prevents users from passing additional patches via `patches`; not necessarily a problem, but something to be aware of.
