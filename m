From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pidgin-discord: init at 0.9.2018.04.10.git.9a97886
Date: Tue, 10 Apr 2018 12:50:52 +0000
Message-ID: <38679.rc180407577@nixpkgs.nixlore.dev>
In-Reply-To: <38679.r110819483@nixpkgs.nixlore.dev>
References: <38679@nixpkgs.nixlore.dev> <38679.r110819483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38679#discussion_r180407577
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-discord/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-discord/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "EionRobb";
> +    repo = "purple-discord";
> +    rev = "9a97886d15a1f028de54b5e6fc54e784531063b0";
> +    sha256 = "0dc344zh1v4yh9c8javcw5ylzwc1wpx0ih8bww8p8cjmhr8kcl32";
> +  };
> +
> +  buildInputs = [ pkgconfig pidgin json_glib ];

`pkgconfig` should go to `nativeBuildInputs`.
