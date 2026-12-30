From: "Wekuz" <Wekuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 17:08:18 +0000
Message-ID: <581672.rc5100824627@nixpkgs.nixlore.dev>
In-Reply-To: <581672.rc5100811020@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.rc5100811020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5100824627
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230170818.c64vdpBi7Vvte_3mfyKeYJn-WJd-TD8xsklpxbsqB_w@z>

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -1,102 +1,211 @@
> [...]
> +    if isAttrs value then
> +      concatMapAttrs (
> +        key: toEnv (!keepCase && elem key mapSettings) "${name}_${if keepCase then key else toUpper key}"
> +      ) value
> +    else if isList value then
> +      mergeAttrsList (imap0 (index: toEnv false "${name}_${toString index}") value)
> +    else
> +      optionalAttrs (!isNull value) { ${name} = mkValueStringDefault { } value; };

Found the actual rules:
The names of the variables can contain ASCII letters, digits, and the underscore character. Variable names cannot be empty or start with a digit. In variable values, most characters are allowed, but non-printable characters are currently rejected.
https://man7.org/linux/man-pages/man5/systemd.exec.5.html#ENVIRONMENT
