From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Tue, 10 Dec 2019 22:31:14 +0000
Message-ID: <53843.rc356313808@nixpkgs.nixlore.dev>
In-Reply-To: <53843.rc356297766@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev> <53843.rc356297766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r356313808
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -365,6 +373,63 @@ in
> [...]
> +            text = ''
> +              [Desktop Entry]
> +              Version=1.0
> +              Type=XSession
> +              TryExec=${script}
> +              Exec=${script}
> +              Name=${sessionName}
> +              Comment=

How about an optional string `dm.name` upcased that excludes `none`?
```
${optionalString (dm.name != "none") ''
DesktopNames=${dm.name}
''}
```

can't remember if there's a capitalize function in nix.
