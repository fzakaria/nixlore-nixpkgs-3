From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: rename option meta-data to tags
Date: Fri, 07 Sep 2018 12:58:04 +0000
Message-ID: <46120.rc215949429@nixpkgs.nixlore.dev>
In-Reply-To: <46120.rc215533486@nixpkgs.nixlore.dev>
References: <46120@nixpkgs.nixlore.dev> <46120.rc215533486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46120#discussion_r215949429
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

Seems like unnecessary complication to me. Do we really need to support 2.6.1 given that 3.0 has been stable for months? At work we found that <3.0 in nixpkgs didn't even work correctly, and required patches to run at all.
