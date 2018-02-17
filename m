From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.taskwhisperer: init at v11
Date: Sat, 17 Feb 2018 07:57:44 +0000
Message-ID: <35066.rc168915837@nixpkgs.nixlore.dev>
In-Reply-To: <35066.patch.05d9196f7b23@nixpkgs.nixlore.dev>
References: <35066@nixpkgs.nixlore.dev> <35066.patch.05d9196f7b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35066#discussion_r168915837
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

There are additional mentions of task binary in the `extra/*` files.
