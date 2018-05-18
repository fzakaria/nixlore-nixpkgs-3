From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: add custom options
Date: Fri, 18 May 2018 10:39:50 +0000
Message-ID: <40692.rc189230162@nixpkgs.nixlore.dev>
In-Reply-To: <40692.patch.ad11b960e9bd@nixpkgs.nixlore.dev>
References: <40692@nixpkgs.nixlore.dev> <40692.patch.ad11b960e9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40692#discussion_r189230162
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -272,6 +272,28 @@ in
> [...]
>        };
>  
> +      logLevel = mkOption {
> +        type = types.enum [ "QUIET" "FATAL" "ERROR" "INFO" "VERBOSE" "DEBUG" "DEBUG1" "DEBUG2" "DEBUG3" ];
> +        default = "VERBOSE";
> +        description = ''
> +          Gives the verbosity level that is used when logging messages from sshd(8). The possible values are:
> +          QUIET, FATAL, ERROR, INFO, VERBOSE, DEBUG, DEBUG1, DEBUG2, and DEBUG3. The default is INFO. DEBUG and DEBUG1

If the default is INFO, why did you set `default = "VERBOSE"`? We can keep the previous default of VERBOSE but you'll have to update the description.
