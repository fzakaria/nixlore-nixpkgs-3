From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: build with meson
Date: Sun, 17 Mar 2019 06:36:55 +0000
Message-ID: <57773.rc266226267@nixpkgs.nixlore.dev>
In-Reply-To: <57773.patch.4c77d471e40a@nixpkgs.nixlore.dev>
References: <57773@nixpkgs.nixlore.dev> <57773.patch.4c77d471e40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57773#discussion_r266226267
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdrm/default.nix b/pkgs/development/libraries/libdrm/default.nix
> @@ -1,18 +1,21 @@
> [...]
> +  name = "libdrm-${version}";
> +  version = "2.4.97";
> +  rev = "${name}";
> +  sha256 = "065w0zyyfv3yzlw76pvsdjrkxd46wp5cwv472766is0mbi212rdp";
> +
> +  src = fetchgit {
> +    url = "https://gitlab.freedesktop.org/mesa/drm";
> +    inherit rev sha256;

Why the change of source?
