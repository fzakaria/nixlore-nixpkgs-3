From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add and enable Bolt to support Thunderbolt 3 settings in GNOME
Date: Tue, 19 Feb 2019 13:21:48 +0000
Message-ID: <56046.rc258034717@nixpkgs.nixlore.dev>
In-Reply-To: <56046.rc258018747@nixpkgs.nixlore.dev>
References: <56046@nixpkgs.nixlore.dev> <56046.rc258018747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56046#discussion_r258034717
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bolt/default.nix b/pkgs/os-specific/linux/bolt/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "bolt";
> +    rev = "${version}";
> +    sha256 = "0xn2c31kcjh1j76gq1qrcxwjyjyqnsxygkfrvh3xk07qc92f99xd";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson ninja pkgconfig umockdev
> +    git asciidoc libxml2 libxslt docbook_xml_dtd_45 docbook_xsl

No, we don't. Removing.

The `meson.build` file [uses git to set a release tag](https://gitlab.freedesktop.org/bolt/bolt/blob/0.7/meson.build#L162-173), so I thought we needed it, too. But since `fetchFromGitLab` is going to download an archive anyways, it's moot.
