From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: rename option meta-data to tags
Date: Mon, 10 Sep 2018 14:49:27 +0000
Message-ID: <46120.rc216351136@nixpkgs.nixlore.dev>
In-Reply-To: <46120.rc215533486@nixpkgs.nixlore.dev>
References: <46120@nixpkgs.nixlore.dev> <46120.rc215533486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46120#discussion_r216351136
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -219,7 +219,7 @@ in
>              cat > "${cfg.dataDir}/buildkite-agent.cfg" <<EOF
>              token="$(cat ${toString cfg.tokenPath})"
>              name="${cfg.name}"
> -            meta-data="${cfg.meta-data}"
> +            tags="${cfg.tags}"

Alright, I agree that if both versions are present and available in nixpkgs, both should be usable by the available service module. I was postulating we should deprecate the older version, but I'm not sure I should be doing that in this PR. Which makes this PR kinda pointless. I'll try to submit a new PR that addresses my position correctly.
