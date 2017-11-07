From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: fix X.org session script logging
Date: Tue, 07 Nov 2017 09:30:44 +0000
Message-ID: <29401.rc149311360@nixpkgs.nixlore.dev>
In-Reply-To: <29401.rc149243292@nixpkgs.nixlore.dev>
References: <29401@nixpkgs.nixlore.dev> <29401.rc149243292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29401#discussion_r149311360
X-GitHub-Login: rnhmjoj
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

@rycee First, thank you for the review. Yes, you are correct.
I tried `exec > >(tee -i ~/.xsession-errors) 2> >(tee -i ~/.xsession-errors >&2)` and seems to work.
The problem is that the script is executed multiple times and worse, if both `logXsession` and `logToJournal` are false the script is not executed at all.

I'm not sure how to deal with this.
