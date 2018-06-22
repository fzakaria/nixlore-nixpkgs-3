From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] linux: translate config to structured config
Date: Fri, 22 Jun 2018 06:01:23 +0000
Message-ID: <41393.rc197347834@nixpkgs.nixlore.dev>
In-Reply-To: <41393.rc196854175@nixpkgs.nixlore.dev>
References: <41393@nixpkgs.nixlore.dev> <41393.rc196854175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41393#discussion_r197347834
X-GitHub-Login: teto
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

Now that it's there I would say keep it, some people might run their own 3.X kernel and might appreciate it ? I am good either way.
