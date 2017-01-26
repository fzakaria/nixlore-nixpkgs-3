From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 17:12:20 +0000
Message-ID: <16654.rc98042395@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.01e6b82f3f55@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.01e6b82f3f55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r98042395
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/permissions-wrappers/setcap-wrappers.nix b/nixos/modules/security/permissions-wrappers/setcap-wrappers.nix
> @@ -0,0 +1,162 @@
> [...]
> +          SETCAP_PATH=${config.system.path}/bin:${config.system.path}/sbin
> +
> +          # When a program is removed from the security.setcapCapabilities
> +          # list we have to remove all of the previous program wrappers
> +          # and re-build them minus the wrapper for the program removed,
> +          # hence the rm here in the activation script.
> +
> +          rm -f ${setcapWrapperDir}/*

This means that the setcap wrappers are not updated atomically, which is undesirable. But actually it's not clear to me why a separate directory for setcap wrappers is needed.
