From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slstatus: init at unstable-2018-03-28
Date: Sat, 24 Mar 2018 17:11:51 +0000
Message-ID: <37706.rc176914557@nixpkgs.nixlore.dev>
In-Reply-To: <37706.patch.f51e6696eb63@nixpkgs.nixlore.dev>
References: <37706@nixpkgs.nixlore.dev> <37706.patch.f51e6696eb63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37706#discussion_r176914557
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slstatus/default.nix b/pkgs/applications/misc/slstatus/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchgit {
> +    url = https://git.suckless.org/slstatus;
> +    rev = "e79d4932ea413c277425ff92c456741e0730c3d6";
> +    sha256 = "1c1al3vkywv0rpg4qaa67wvnc1v5ggvlsc1ynq11cr8gs4msvcl0";
> +  };
> +
> +  configFile = optionalString (conf!=null) (writeText "config.def.h" conf);
> +  preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";

I think it would be better to not do the String -> Path conversions here, because it could be the case that the user wants to provide their own file, so they'd have to pass `builtins.readFile ./my-config.def.h`, which would only get converted right back to a file here.

So I suggest making `conf` a path parameter, removing the configFile attribute and just using `cp ${conf} config.def.h`. Also an assertion that checks for `conf` actually being a path (starts with "/") would be nice, along with a simple message.

And probably `configFile` would be a better name then, there's a couple uses of a `configFile` argument throughout nixpkgs already.
