From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: enable building on darwin
Date: Thu, 01 Feb 2018 10:30:00 +0000
Message-ID: <34488.rc165313316@nixpkgs.nixlore.dev>
In-Reply-To: <34488.patch.bbe79073d361@nixpkgs.nixlore.dev>
References: <34488@nixpkgs.nixlore.dev> <34488.patch.bbe79073d361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34488#discussion_r165313316
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/buildkite-agent/default.nix b/pkgs/development/tools/continuous-integration/buildkite-agent/default.nix
> @@ -44,6 +44,6 @@ buildGoPackage {
>      homepage = https://buildkite.com/docs/agent;
>      license = licenses.mit;
>      maintainers = with maintainers; [ pawelpacana zimbatm ];
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

Best to just say `platforms.unix`
