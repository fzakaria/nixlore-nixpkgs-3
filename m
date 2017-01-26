From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 11:46:55 +0000
Message-ID: <16654.rc97977994@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.e92b8402b05f@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.e92b8402b05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r97977994
X-GitHub-Login: teh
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

This is cool but also a bit funky: inserting non-trivial amounts of bash into the permissions-wrappers in-place doesn't seem like a great thing to do, but I don't have a better one right now, either. bash functions are even more painful :)

(not actionable)
