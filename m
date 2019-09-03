From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix #65564
Date: Tue, 03 Sep 2019 02:17:12 +0000
Message-ID: <67968.rc320070381@nixpkgs.nixlore.dev>
In-Reply-To: <67968.patch.b52dfd300709@nixpkgs.nixlore.dev>
References: <67968@nixpkgs.nixlore.dev> <67968.patch.b52dfd300709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67968#discussion_r320070381
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/qt-env-vars.patch b/pkgs/applications/virtualization/virtualbox/qt-env-vars.patch
> @@ -0,0 +1,15 @@
> [...]
> +@@ -2131,6 +2131,12 @@ static void supR3HardenedMainPurgeEnvironment(char **envp)
> +         /** @todo Call NT API to do the same. */
> + #endif
> +     }
> ++
> ++    /*
> ++     * NixOS hack: Set QT_PLUGIN_PATH to make Qt find plugins. The placeholder
> ++     * on the right will be replaced with the correct value by the builder.

Can we use `substituteAll` instead of the manual `sed`? Many examples of how we use this in gtk packaging `fix-paths.patch`s
