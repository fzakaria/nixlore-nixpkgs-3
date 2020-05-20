From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] earlyoom: patch absolute dbus path and make nixos module up to date
Date: Wed, 20 May 2020 18:32:56 +0000
Message-ID: <88443.rc428223938@nixpkgs.nixlore.dev>
In-Reply-To: <88443.patch.5742bdeb6aca@nixpkgs.nixlore.dev>
References: <88443@nixpkgs.nixlore.dev> <88443.patch.5742bdeb6aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88443#discussion_r428223938
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
> @@ -67,9 +67,19 @@ in
> [...]
> +
> +      enableNotifications = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Send notifications about killed processes via the system d-bus.
> +          To actually see the notifications in your GUI session, you need to have
> +          <literal>systembus-notify</literal> running as your user.

Maybe we should package this? Opened https://github.com/rfjakob/systembus-notify/issues/3 for a user service
