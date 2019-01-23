From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] create_ap: init at 0.4.6
Date: Wed, 23 Jan 2019 21:11:59 +0000
Message-ID: <54000.rc250373754@nixpkgs.nixlore.dev>
In-Reply-To: <54000.patch.3f8973139471@nixpkgs.nixlore.dev>
References: <54000@nixpkgs.nixlore.dev> <54000.patch.3f8973139471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000#discussion_r250373754
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/create_ap/default.nix b/pkgs/tools/networking/create_ap/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "oblique";
> +    repo = "create_ap";
> +    rev = "37063afcd4e10b44bb0a94b74b32d04e03baad60";
> +    sha256 = "0wwwdc63vg987512nac46h91lg0a1gzigdqrgijk4b4andr94cp4";
> +  };
> +
> +  buildInputs = [ pkgs.makeWrapper ];

Should be `nativeBuildInputs`
