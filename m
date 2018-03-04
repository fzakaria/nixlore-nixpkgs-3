From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.2.4 -> 2.3.0
Date: Sun, 04 Mar 2018 07:14:35 +0000
Message-ID: <36281.rc172039361@nixpkgs.nixlore.dev>
In-Reply-To: <36281.rc172038962@nixpkgs.nixlore.dev>
References: <36281@nixpkgs.nixlore.dev> <36281.rc172038962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36281#discussion_r172039361
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -1,28 +1,51 @@
> [...]
> +, yubikey-personalization
> +, libXi
> +, qtx11extras
> +
> +, withKeePassBrowser ? true
> +, withKeePassHTTP ? false
> +, withKeePassNetworking ? false
> +, withKeePassSSHAgent ? false

I don't use the feature, so I don't have much of an opinion on this. I went with the [default](https://github.com/keepassxreboot/keepassxc/blob/a06e85f6ceac39851ca694464f74c927dd953f1e/CMakeLists.txt#L50), but I'm happy to change it if it's generally useful to others.
