From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix #65564
Date: Tue, 03 Sep 2019 02:18:17 +0000
Message-ID: <67968.rc320070504@nixpkgs.nixlore.dev>
In-Reply-To: <67968.patch.b52dfd300709@nixpkgs.nixlore.dev>
References: <67968@nixpkgs.nixlore.dev> <67968.patch.b52dfd300709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67968#discussion_r320070504
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/qt-env-vars.patch b/pkgs/applications/virtualization/virtualbox/qt-env-vars.patch
> @@ -0,0 +1,15 @@
> [...]
> + #endif
> +     }
> ++
> ++    /*
> ++     * NixOS hack: Set QT_PLUGIN_PATH to make Qt find plugins. The placeholder
> ++     * on the right will be replaced with the correct value by the builder.
> ++     */
> ++    setenv("QT_PLUGIN_PATH", "<QT_PLUGIN_PATH>", /*overwrite=*/ 1);

Prepare for this to be a reference point for when anyone else bumps into an issue like this :smile:  
(and suddenly there's 15 more patches like it)
