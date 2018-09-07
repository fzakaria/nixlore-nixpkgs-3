From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: rename option meta-data to tags
Date: Fri, 07 Sep 2018 13:05:44 +0000
Message-ID: <46120.rc215951412@nixpkgs.nixlore.dev>
In-Reply-To: <46120.rc215533486@nixpkgs.nixlore.dev>
References: <46120@nixpkgs.nixlore.dev> <46120.rc215533486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46120#discussion_r215951412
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

What would you suggest instead? In the current state of this PR, enabling the agent would simply fail unless the package is overwritten.

As I said in my second option, I think it's fine to make this module incompatible with earlier versions, but then it should in fact be made incompatible with earlier versions. At the very least, the default package should change, and a release note would be great, if relevant. :)
