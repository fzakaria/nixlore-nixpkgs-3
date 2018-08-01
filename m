From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tomcat: add purifyOnStart option
Date: Wed, 01 Aug 2018 17:19:13 +0000
Message-ID: <44303.rc206963442@nixpkgs.nixlore.dev>
In-Reply-To: <44303.rc206937387@nixpkgs.nixlore.dev>
References: <44303@nixpkgs.nixlore.dev> <44303.rc206937387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44303#discussion_r206963442
X-GitHub-Login: pvgoran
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

> Is it possible to do it more explicit?

Yes, this can work as well. Though I would also include `bin` which is a symlink created by the script. And `work` needs to be excluded (see below).

> Are there any files in those directory that should be not deleted?

In fact, there are. The session files, named `SESSIONS.ser` by default, can exist inside the `work` directory, and they shouldn't be deleted.

On the other hand, `work` serves as a cache for compiled JSP files, and in certain corner cases Tomcat can improperly use the cached files from an old deployment. But these corner cases should be very uncommon (if at all possible), so probably it doesn't make much spending code lines on handling them.
