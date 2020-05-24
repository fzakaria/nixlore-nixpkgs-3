From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] earlyoom: patch absolute dbus path and make nixos module up to date
Date: Sun, 24 May 2020 06:03:25 +0000
Message-ID: <88443.rc429602409@nixpkgs.nixlore.dev>
In-Reply-To: <88443.rc428223938@nixpkgs.nixlore.dev>
References: <88443@nixpkgs.nixlore.dev> <88443.rc428223938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88443#discussion_r429602409
X-GitHub-Login: oxalica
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

Should I make `environment.systemPackages = [ pkgs.systembus-notify ];` when notification is enabled? But this requires #88441 to be merged first.
