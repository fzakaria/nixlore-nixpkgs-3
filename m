From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: fix X.org session script logging
Date: Tue, 07 Nov 2017 00:22:53 +0000
Message-ID: <29401.rc149243292@nixpkgs.nixlore.dev>
In-Reply-To: <29401.patch.72fac55d0d99@nixpkgs.nixlore.dev>
References: <29401@nixpkgs.nixlore.dev> <29401.patch.72fac55d0d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29401#discussion_r149243292
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -72,7 +72,7 @@ let
>        sessionType="$1"
>        if [ "$sessionType" = default ]; then sessionType=""; fi
>  
> -      ${optionalString (!cfg.displayManager.job.logsXsession && !cfg.displayManager.logToJournal) ''
> +      ${optionalString cfg.displayManager.job.logsXsession ''

Hmm, if they are not mutually exclusive then in the case where both `logsXsession` and `logToJournal` are `true` wouldn't you need to both redirect stdout/stderr to the file and pass them on to the journal? Something like
```bash
exec > >(tee -i ~/.xsession-errors) 2> >(tee -i /dev/stderr >> ~/.xsession-errors)
```
Disclamer: I don't know if the above is correct.
