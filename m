From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: rename option meta-data to tags
Date: Thu, 06 Sep 2018 08:14:33 +0000
Message-ID: <46120.rc215533486@nixpkgs.nixlore.dev>
In-Reply-To: <46120.patch.8434f6364b54@nixpkgs.nixlore.dev>
References: <46120@nixpkgs.nixlore.dev> <46120.patch.8434f6364b54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46120#discussion_r215533486
X-GitHub-Login: srhb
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

It looks like this change was introduced in https://github.com/buildkite/agent/blob/master/CHANGELOG.md#added-18

The default version the module uses is 2.6.1. Will this not fail given tags instead of meta-data?

A solution would be to either support both or at the very least change the default and assert that the version is in fact above 3.0-beta.22
