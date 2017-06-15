From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik & piwik service: init at 3.0.4
Date: Thu, 15 Jun 2017 20:45:30 +0000
Message-ID: <26073.rc122308702@nixpkgs.nixlore.dev>
In-Reply-To: <26073.patch.55844c8380b2@nixpkgs.nixlore.dev>
References: <26073@nixpkgs.nixlore.dev> <26073.patch.55844c8380b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26073#discussion_r122308702
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/piwik/default.nix b/pkgs/servers/web-apps/piwik/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  phases = [ "unpackPhase" "patchPhase" "installPhase" ];
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  # regarding substitutes: looks like this is just a bug / confusion of the directories, and nobod yhas tested this.
> +  # PR at https://github.com/piwik/piwik/pull/11661
> +  patchPhase = ''

Consider `postPatch`; at least in general its nice to allow applying arbitrary patches via override.  Specifying a custom patch phase prevents that.
