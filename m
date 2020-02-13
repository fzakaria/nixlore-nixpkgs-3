From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Thu, 13 Feb 2020 23:26:02 +0000
Message-ID: <77383.rc379175497@nixpkgs.nixlore.dev>
In-Reply-To: <77383.patch.08beb3147cb0@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev> <77383.patch.08beb3147cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#discussion_r379175497
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/libreoffice-srcs-additions.json b/pkgs/applications/office/libreoffice/libreoffice-srcs-additions.json
> @@ -1,5 +1,15 @@
>  {
>    "LIBGLTF": {"subdir": "libgltf/"},
>    "ODFVALIDATOR": {"subdir": "../extern/"},
> -  "OFFICEOTRON": {"subdir": "../extern/"}
> +  "OFFICEOTRON": {"subdir": "../extern/"},
> +  "FONT_NOTO_MORE": {"baseurl": "https://noto-website-2.storage.googleapis.com/pkgs"},

Hmm, this downloads 1.1G of fonts which are then not used because we build with `--without-fonts`. Perhaps implement `skip` instead of `baseurl` to save space & time?
