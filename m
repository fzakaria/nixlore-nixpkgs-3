From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nscd: DynamicUser and other cleanups
Date: Sat, 06 Jul 2019 16:57:02 +0000
Message-ID: <64268.rc300836829@nixpkgs.nixlore.dev>
In-Reply-To: <64268.rc300584445@nixpkgs.nixlore.dev>
References: <64268@nixpkgs.nixlore.dev> <64268.rc300584445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64268#discussion_r300836829
X-GitHub-Login: jameysharp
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

Good point about removing `User`, thanks! I've retested with that change and indeed the selected username is still "nscd", as expected.
