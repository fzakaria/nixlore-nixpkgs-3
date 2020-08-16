From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: fix missing hostname in notifications
Date: Sun, 16 Aug 2020 18:41:26 +0000
Message-ID: <82817.rc471144834@nixpkgs.nixlore.dev>
In-Reply-To: <82817.rc471141352@nixpkgs.nixlore.dev>
References: <82817@nixpkgs.nixlore.dev> <82817.rc471141352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82817#discussion_r471144834
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
> @@ -20,7 +20,7 @@ let
>        ${pkgs.coreutils}/bin/cat << EOF
>        From: smartd on ${host} <${nm.sender}>
>        To: undisclosed-recipients:;
> -      Subject: SMART error on $SMARTD_DEVICESTRING: $SMARTD_FAILTYPE
> +      Subject: $SMARTD_SUBJECT

smartmontools already provides a subject for notification emails in `$SMARTD_SUBJECT`.
I think we should use it so that the subject stays consistent with other distros.

Should I split that change in another commit?
