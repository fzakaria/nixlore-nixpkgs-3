From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Sun, 14 Apr 2019 02:24:25 +0000
Message-ID: <58173.rc275138263@nixpkgs.nixlore.dev>
In-Reply-To: <58173.patch.277909caba95@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev> <58173.patch.277909caba95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#discussion_r275138263
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/brillo/default.nix b/pkgs/os-specific/linux/brillo/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner= "cameronnemo";
> +    repo= "brillo";
> +    rev= "v${version}";
> +    sha256 = "0sadsqjxwvmq2jrvq8skvix3jg936k1qsv1x2hw8v9w6craghm99";
> +  };
> +  makeFlags = [ "PREFIX=$(out)" "AADIR=$(out)/etc/apparmor.d"];
> +  nativeBuildInputs = [go-md2man which];

To be consistent with spacing please change to: `nativeBuildInputs = [ go-md2man which ];`
