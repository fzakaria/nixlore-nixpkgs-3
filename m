From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radeon-profile: init at 20161221
Date: Thu, 30 Mar 2017 13:00:38 +0000
Message-ID: <24359.rc108918990@nixpkgs.nixlore.dev>
In-Reply-To: <24359.patch.9b1b22fcb634@nixpkgs.nixlore.dev>
References: <24359@nixpkgs.nixlore.dev> <24359.patch.9b1b22fcb634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24359#discussion_r108918990
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/radeon-profile/default.nix b/pkgs/tools/misc/radeon-profile/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = (fetchFromGitHub {
> +    owner  = "marazmista";
> +    repo   = "radeon-profile";
> +    rev    = version;
> +    sha256 = "0zdmpc0rx6i0y32dcbz02whp95hpbmmbkmcp39f00byvjm5cprgg";
> +  }) + "/radeon-profile";
> +
> +  installPhase = ''

To override a phase like this, the first line must be `runHook preInstall` and the last line must be `runHook postInstall`.
