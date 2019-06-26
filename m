From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetable: init at 1.0.6
Date: Wed, 26 Jun 2019 12:47:30 +0000
Message-ID: <63788.rc297645417@nixpkgs.nixlore.dev>
In-Reply-To: <63788.rc297404022@nixpkgs.nixlore.dev>
References: <63788@nixpkgs.nixlore.dev> <63788.rc297404022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63788#discussion_r297645417
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timetable/default.nix b/pkgs/applications/office/timetable/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  postPatch = ''
> +    chmod +x meson/post_install.py
> +    patchShebangs meson/post_install.py
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Plot out your own timetable for the week and organize it";
> +    homepage = https://github.com/lainsce/timetable;

While this is true that older packages are not using quotes, this is being discussed as a new policy (https://github.com/NixOS/rfcs/pull/45). You don't have to of course, but it would help in the future :)
