From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: add test and additional config options [WIP]
Date: Thu, 20 May 2021 09:36:53 +0000
Message-ID: <68884.rc635938985@nixpkgs.nixlore.dev>
In-Reply-To: <68884.patch.71080dfeb4a4@nixpkgs.nixlore.dev>
References: <68884@nixpkgs.nixlore.dev> <68884.patch.71080dfeb4a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68884#discussion_r635938985
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -137,6 +137,9 @@ with lib;
>      # tarsnap
>      (mkRemovedOptionModule [ "services" "tarsnap" "cachedir" ] "Use services.tarsnap.archives.<name>.cachedir")
> 
> +    # unifi
> +    (mkRemovedOptionModule [ "services" "unifi" "dataDir" ] "To use external storage, configure unifi to use an external Mongo instance and configure that accordingly.")

I'm hesitating if we should eliminate this option.

You're right that we can now use `settings.properties` to configure the mongodb. As far as I can tell, however, the mongodb is only part of the data unifi stores in that directory. Parts of the NixOS community appreciates an ephemeral root filesystem (for example, by mounting `/` as `tmpfs`). Without the `dataDir` option we need a configuration to define all persistent paths. I'm not sure whether this is possible with `settings.properties` alone.
