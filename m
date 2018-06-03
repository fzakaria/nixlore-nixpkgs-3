From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exim: Add unit restart trigger
Date: Sun, 03 Jun 2018 18:35:34 +0000
Message-ID: <41418.rc192598576@nixpkgs.nixlore.dev>
In-Reply-To: <41418.rc192596660@nixpkgs.nixlore.dev>
References: <41418@nixpkgs.nixlore.dev> <41418.rc192596660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41418#discussion_r192598576
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/exim.nix b/nixos/modules/services/mail/exim.nix
> @@ -94,6 +94,7 @@ in
>      systemd.services.exim = {
>        description = "Exim Mail Daemon";
>        wantedBy = [ "multi-user.target" ];
> +      restartTriggers = [ environment.etc."exim.conf".source ];

Sorry, fixed and rebased
