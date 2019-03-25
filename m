From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Mon, 25 Mar 2019 21:35:39 +0000
Message-ID: <58173.rc268861816@nixpkgs.nixlore.dev>
In-Reply-To: <58173.patch.277909caba95@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev> <58173.patch.277909caba95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#discussion_r268861816
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/brillo/default.nix b/pkgs/os-specific/linux/brillo/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  name = "brillo-${version}";
> +  src = fetchFromGitLab {
> +    owner= "cameronnemo";
> +    repo= "brillo";
> +    rev= "v${version}";
> +    sha256 = "1syv3iav7bwr84x9frz1qd6qmgp8ldbjs4gl3r94nhllkai9spaq";
> +  };
> +  makeFlags = [ "PREFIX=" "DESTDIR=$(out)"];

Please do not use `DESTDIR`, it makes the path opaque to the project. `"PREFIX=${placeholder ''out''}"` should be enough. If something does not work such as AppArmor directory, you can override it individually.
