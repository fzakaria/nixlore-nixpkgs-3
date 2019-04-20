From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cleanup redundant text in modules utilizing mkEnableOption
Date: Sat, 20 Apr 2019 10:37:45 +0000
Message-ID: <59911.rc277131163@nixpkgs.nixlore.dev>
In-Reply-To: <59911.patch.2e7dfda3bfb5@nixpkgs.nixlore.dev>
References: <59911@nixpkgs.nixlore.dev> <59911.patch.2e7dfda3bfb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59911#discussion_r277131163
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/offlineimap.nix b/nixos/modules/services/mail/offlineimap.nix
> @@ -7,7 +7,7 @@ let
>  in {
>  
>    options.services.offlineimap = {
> -    enable = mkEnableOption "Offlineimap, a software to dispose your mailbox(es) as a local Maildir(s).";
> +    enable = mkEnableOption "Offlineimap, a software to dispose your mailbox(es) as a local Maildir(s)";

The [official site](https://www.offlineimap.org/) seems to consistently use OfflineIMAP.
```suggestion
    enable = mkEnableOption "OfflineIMAP, a software to dispose your mailbox(es) as a local Maildir(s)";
```
