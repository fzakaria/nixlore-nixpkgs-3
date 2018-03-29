From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slstatus: init at unstable-2018-03-28
Date: Thu, 29 Mar 2018 11:22:25 +0000
Message-ID: <37706.rc178026076@nixpkgs.nixlore.dev>
In-Reply-To: <37706.rc176914557@nixpkgs.nixlore.dev>
References: <37706@nixpkgs.nixlore.dev> <37706.rc176914557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37706#discussion_r178026076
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

I see, didn't know that. While I don't like this approach because it possibly does redundant work, I think it it makes sense to have some regularity, so yeah that's okay
