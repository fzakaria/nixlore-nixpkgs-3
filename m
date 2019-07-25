From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: init at 0.0.1
Date: Thu, 25 Jul 2019 04:16:19 +0000
Message-ID: <65362.rc307108796@nixpkgs.nixlore.dev>
In-Reply-To: <65362.r266392726@nixpkgs.nixlore.dev>
References: <65362@nixpkgs.nixlore.dev> <65362.r266392726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65362#discussion_r307108796
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/calls/default.nix b/pkgs/applications/radio/calls/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    owner = "Librem5";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0qjgajrq3kbml3zrwwzl23jbj6y62ccjakp667jq57jbs8af77pq";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson ninja pkgconfig libhandy modemmanager

libhandy is a runtime dependency - should go into ```buildInputs```.
