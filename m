From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nscd: DynamicUser and other cleanups
Date: Fri, 05 Jul 2019 08:17:49 +0000
Message-ID: <64268.rc300584445@nixpkgs.nixlore.dev>
In-Reply-To: <64268.patch.d79584c90253@nixpkgs.nixlore.dev>
References: <64268@nixpkgs.nixlore.dev> <64268.patch.d79584c90253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64268#discussion_r300584445
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
> @@ -67,6 +55,9 @@ in
>          serviceConfig =
>            { ExecStart = "@${pkgs.glibc.bin}/sbin/nscd nscd";
>              Type = "forking";
> +            User = "nscd";
> +            DynamicUser = true;

So that means that systemd will no longer try to use nscd to check the dynamic user? How do they implement that?
