From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildkite: allow configuration and actual use of agent-specific hooks
Date: Thu, 28 Dec 2017 10:21:02 +0000
Message-ID: <32387.rc158924257@nixpkgs.nixlore.dev>
In-Reply-To: <32387.patch.b4087cb38891@nixpkgs.nixlore.dev>
References: <32387@nixpkgs.nixlore.dev> <32387.patch.b4087cb38891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32387#discussion_r158924257
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -31,6 +31,15 @@ in
>          '';
>        };
>  
> +      hooksPath = mkOption {
> +        type = types.str;

Should be `types.path`
