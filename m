From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: allow specifying whether to remove rules_cc
Date: Tue, 26 Nov 2019 18:25:51 +0000
Message-ID: <74013.rc350909092@nixpkgs.nixlore.dev>
In-Reply-To: <74013.patch.8b825960b1be@nixpkgs.nixlore.dev>
References: <74013@nixpkgs.nixlore.dev> <74013.patch.8b825960b1be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74013#discussion_r350909092
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -4,10 +4,20 @@
> [...]
> +  name
> +, bazelFlags ? []
> +, bazelBuildFlags ? []
> +, bazelFetchFlags ? []
> +, bazelTarget
> +, buildAttrs
> +, fetchAttrs
> +, removeRulesCC ? true

Can you add the description from the PR as a comment here?
