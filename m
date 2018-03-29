From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slstatus: init at unstable-2018-03-28
Date: Thu, 29 Mar 2018 09:18:37 +0000
Message-ID: <37706.rc177998337@nixpkgs.nixlore.dev>
In-Reply-To: <37706.rc176914557@nixpkgs.nixlore.dev>
References: <37706@nixpkgs.nixlore.dev> <37706.rc176914557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37706#discussion_r177998337
X-GitHub-Login: oxzi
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

I have to admit that I'm not a big fan from this solution, which I adapted from the `nixpkgs/pkgs/applications/misc/st/default.nix`-file. Isn't it better if there is at least some regularity? That's the reason why I choose this way.
