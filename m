From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: read dbus files only from the system profile
Date: Wed, 14 Oct 2026 18:06:31 +0000
Message-ID: <573943.rc4274464997@nixpkgs.nixlore.dev>
In-Reply-To: <573943.patch.a9966de55a05@nixpkgs.nixlore.dev>
References: <573943@nixpkgs.nixlore.dev> <573943.patch.a9966de55a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573943#discussion_r4274464997
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014180631.gENWu4bnP3Nmnt-HZWj1AWIoH39h-Zyd8dG_zRSka4k@z>

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -91,6 +98,11 @@ in
>            {file}`«pkg»/etc/dbus-1/session.d`
>            {file}`«pkg»/share/dbus-1/session.d`
>            {file}`«pkg»/share/dbus-1/services`
> +
> +          The system bus only reads system services and policy from these
> +          packages. Session services are found through
> +          {env}`XDG_DATA_DIRS`, so they also work when installed through
> +          {option}`environment.systemPackages` or a user profile.

Do we prefer using `environment.systemPackages` to install session services? That’s what this comment makes me think. But could this give the impression that `services.dbus.packages` does not work?
