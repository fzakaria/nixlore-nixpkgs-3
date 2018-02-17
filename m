From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.taskwhisperer: init at v11
Date: Sat, 17 Feb 2018 08:00:17 +0000
Message-ID: <35066.rc168915881@nixpkgs.nixlore.dev>
In-Reply-To: <35066.rc168915837@nixpkgs.nixlore.dev>
References: <35066@nixpkgs.nixlore.dev> <35066.rc168915837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35066#discussion_r168915881
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/taskwhisperer/default.nix b/pkgs/desktops/gnome-3/extensions/taskwhisperer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ taskwarrior ];
> +
> +  uuid = "taskwhisperer-extension@infinicode.de";
> +
> +  installPhase = ''
> +    sed -i "s,\['task',\['${taskwarrior}/bin/task',g" taskService.js

Also it would be better to use patch and `substituteAll` – it makes it easier to track if the replacement is necessary. See for example https://github.com/NixOS/nixpkgs/blob/f2fd4a5219fc4fc0d10cd29a842f0c1683095bdb/pkgs/applications/video/gnome-mplayer/default.nix#L18-L24
