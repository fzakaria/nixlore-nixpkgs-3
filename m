From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] linux: translate config to structured config
Date: Wed, 20 Jun 2018 16:39:31 +0000
Message-ID: <41393.rc196854175@nixpkgs.nixlore.dev>
In-Reply-To: <41393.patch.e0662372ae58@nixpkgs.nixlore.dev>
References: <41393@nixpkgs.nixlore.dev> <41393.patch.e0662372ae58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41393#discussion_r196854175
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -1,726 +1,704 @@
> [...]
> +
> +    debug = {
> +      DEBUG_INFO                = if (features.debug or false) then yes else no;
> +      DEBUG_KERNEL              = yes;
> +      DEBUG_DEVRES              = no;
> +      TIMER_STATS               = whenOlder "4.11" yes;
> +      DEBUG_NX_TEST             = whenOlder "4.11" no;
> +      CPU_NOTIFIER_ERROR_INJECT = whenOlder "4.4" (option no);

Since there are no kernels <4.4, should we maybe just remove all the options for really old kernels?
And things such as `whenAtLeast "3.4" yes` may as well just be `yes`
