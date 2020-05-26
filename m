From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 26 May 2020 23:05:43 +0000
Message-ID: <88767.rc430754920@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429636138@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429636138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r430754920
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
> +    repo = "libgnome-volume-control";
> +    rev = "ae1a34aafce7026b8c0f65a43c9192d756fe1057";
> +    sha256 = "0a4qh5pgyjki904qf7qmvqz2ksxb0p8xhgl2aixfbhixn0pw6saw";
> +  };
> +
> +  # The upstream desktop file in phosh repo points to a stub executable

`depdatadir` defaults to `datadir`, which we set, though:

https://source.puri.sm/Librem5/squeekboard/-/blob/81961172691514c8a72388c538e111dcea327d1e/meson.build#L47-52

The issue is likely that the dbusdir is not used anywhere:

https://source.puri.sm/search?utf8=%E2%9C%93&search=dbusdir&group_id=&project_id=626&search_code=true&repository_ref=81961172691514c8a72388c538e111dcea327d1e&nav_source=navbar
