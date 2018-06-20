From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] linux: translate config to structured config
Date: Wed, 20 Jun 2018 16:40:34 +0000
Message-ID: <41393.rc196854939@nixpkgs.nixlore.dev>
In-Reply-To: <41393.patch.e0662372ae58@nixpkgs.nixlore.dev>
References: <41393@nixpkgs.nixlore.dev> <41393.patch.e0662372ae58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41393#discussion_r196854939
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -1,726 +1,704 @@
> [...]
> +
> +    power-management = {
> +      PM_RUNTIME                       = whenOlder "3.19" yes;
> +      PM_ADVANCED_DEBUG                = yes;
> +      X86_INTEL_LPSS                   = whenAtLeast "3.11" yes;
> +      X86_INTEL_PSTATE                 = whenAtLeast "3.10" yes;
> +      INTEL_IDLE                       = yes;
> +      CPU_FREQ_DEFAULT_GOV_PERFORMANCE = yes;

We may want to add the other governors as options here
