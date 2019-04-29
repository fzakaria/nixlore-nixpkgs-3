From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove usage of isNull
Date: Mon, 29 Apr 2019 07:31:34 +0000
Message-ID: <60406.rc279258160@nixpkgs.nixlore.dev>
In-Reply-To: <60406.rc279252861@nixpkgs.nixlore.dev>
References: <60406@nixpkgs.nixlore.dev> <60406.rc279252861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60406#discussion_r279258160
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -236,7 +236,7 @@ in
>        };
>  
>      assertions = [
> -      { assertion = cfg.hooksPath == hooksDir || all isNull (attrValues cfg.hooks);
> +      { assertion = cfg.hooksPath == hooksDir || all (attrValues cfg.hooks == null);

Ooops, I hope that's the only one where I changed the semantics.
