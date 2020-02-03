From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todoist-electron: init at 1.19
Date: Mon, 03 Feb 2020 22:50:56 +0000
Message-ID: <79167.rc374386821@nixpkgs.nixlore.dev>
In-Reply-To: <79167.patch.00d67e5ac976@nixpkgs.nixlore.dev>
References: <79167@nixpkgs.nixlore.dev> <79167.patch.00d67e5ac976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79167#discussion_r374386821
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/todoist-electron/default.nix b/pkgs/applications/misc/todoist-electron/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  desktopItem = makeDesktopItem {
> +    name = "Todoist";
> +    exec = "todoist";
> +    desktopName = "Todoist";
> +    categories = "Utility;Productivity";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper dpkg ];
```
