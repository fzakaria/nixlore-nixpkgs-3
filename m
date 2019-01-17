From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 01:18:08 +0000
Message-ID: <48637.rc248510741@nixpkgs.nixlore.dev>
In-Reply-To: <48637.r193390471@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.r193390471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248510741
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/apps/elementary-terminal/default.nix b/pkgs/desktops/elementary/apps/elementary-terminal/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    gtk3
> +    libgee
> +    libnotify
> +    vte
> +  ];
> +
> +  # See https://github.com/elementary/terminal/commit/914d4b0e2d0a137f12276d748ae07072b95eff80
> +  mesonFlags = "-Dubuntu-bionic-patched-vte=false";

For consistency

```suggestion
  mesonFlags = [ "-Dubuntu-bionic-patched-vte=false" ];
```
