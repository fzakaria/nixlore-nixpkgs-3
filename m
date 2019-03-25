From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Giada: initialize at 0.15.4
Date: Mon, 25 Mar 2019 10:57:10 +0000
Message-ID: <58233.rc268584605@nixpkgs.nixlore.dev>
In-Reply-To: <58233.patch.b11c79cc760b@nixpkgs.nixlore.dev>
References: <58233@nixpkgs.nixlore.dev> <58233.patch.b11c79cc760b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58233#discussion_r268584605
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/giada/default.nix b/pkgs/applications/audio/giada/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    owner = "monocasual";
> +    repo = "giada";
> +    rev = "0e9a7aa5184dc73c6d39e2e5ee6c088c46b28aa6";
> +    sha256 = "17ggz04gczldhy2lf0v36bgc29dyjpjbxd0f3jj7y4sv2ya5bwv9";
> +  };
> +
> +  buildInputs = [
> +    autoconf

Programs run during build should go to `nativeBuildInputs`.
