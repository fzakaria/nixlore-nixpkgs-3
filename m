From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tomcat: add purifyOnStart option
Date: Wed, 01 Aug 2018 16:00:34 +0000
Message-ID: <44303.rc206937387@nixpkgs.nixlore.dev>
In-Reply-To: <44303.patch.a57bbf4e6319@nixpkgs.nixlore.dev>
References: <44303@nixpkgs.nixlore.dev> <44303.patch.a57bbf4e6319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44303#discussion_r206937387
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
> @@ -185,6 +188,11 @@ in
>        after = [ "network.target" ];
>  
>        preStart = ''
> +        # Delete everything but logs from the existing base directory
> +        # (we don't want remainders of old configuration!)
> +        [[-e ${cfg.baseDir} ]] \
> +          && find ${cfg.baseDir} -mindepth 1 -maxdepth 1 -not -name logs -exec rm -rf '{}' '+'

Is it possible to do it more explicit?

```
rm -rf ${cfg.baseDir}/{conf,virtualhosts,temp,lib,shared/lib,webapps,work}
```

Are there any files in those directory that should be not deleted? I am not an expert when it comes to tomcat related applications.
