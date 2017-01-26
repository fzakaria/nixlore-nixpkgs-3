From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 17:30:24 +0000
Message-ID: <16654.rc98046308@nixpkgs.nixlore.dev>
In-Reply-To: <16654.rc97977994@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.rc97977994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r98046308
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/permissions-wrappers/default.nix b/nixos/modules/security/permissions-wrappers/default.nix
> @@ -0,0 +1,198 @@
> [...]
> +          # programs to be wrapped.
> +          PERMISSIONS_WRAPPER_PATH=${config.system.path}/bin:${config.system.path}/sbin
> +
> +          mkdir -p ${run-permissionsWrapperDir}
> +          permissionsWrapperDir=$(mktemp --directory --tmpdir=${run-permissionsWrapperDir} permissions-wrappers.XXXXXXXXXX)
> +          chmod a+rx $permissionsWrapperDir
> +
> +          ${lib.concatMapStrings configureSetcapWrapper (builtins.filter isNotNull cfg.setcap)}

It is, I did it this way more to follow how the original `setuid-wrappers` was doing it. I don't particularly like it though and I also dislike putting this much "work" into an activation script.

I do think this is worth re-thinking through but I certainly don't have the time for it personally.

Is there a preferred guideline for TODO comments or tasks so we can capture these thoughts?
