From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acpid: add option to log events
Date: Fri, 16 Feb 2018 10:39:24 +0000
Message-ID: <35026.rc168723173@nixpkgs.nixlore.dev>
In-Reply-To: <35026.patch.444cdf045449@nixpkgs.nixlore.dev>
References: <35026@nixpkgs.nixlore.dev> <35026.patch.444cdf045449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35026#discussion_r168723173
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
> @@ -142,7 +148,7 @@ in
>          ConditionPathExists = [ "/proc/acpi" ];
>        };
>  
> -      script = "acpid --confdir ${acpiConfDir}";
> +      script = "acpid ${if config.services.acpid.logEvents then "--logevents" else ""} --confdir ${acpiConfDir}";

`lib.optionalString`?
