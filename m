From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-libnotify-plus: init at 2018-05-30, as well as dependency
Date: Fri, 20 Nov 2020 09:35:51 +0000
Message-ID: <65426.rc527565465@nixpkgs.nixlore.dev>
In-Reply-To: <65426.patch.5a8617c4edf8@nixpkgs.nixlore.dev>
References: <65426@nixpkgs.nixlore.dev> <65426.patch.5a8617c4edf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65426#discussion_r527565465
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-events/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-events/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sardemff7";
> +    repo = pname;
> +    rev = "7b01b0a2724f675dadf41a8d8e9bee203ef1ccc2";
> +    sha256 = "1mhg40swa12inkdhhxf6x9c45h2dijzvdlx1325zgvs2k1vv0a3k";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig intltool ];

In new expressions, `pkg-config` should be used instead of the `pkgconfig` alias.
