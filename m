From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-airscan: init at 0.9.17
Date: Tue, 17 Mar 2020 12:36:46 +0000
Message-ID: <82267.rc393647007@nixpkgs.nixlore.dev>
In-Reply-To: <82267.patch.af7de69849e1@nixpkgs.nixlore.dev>
References: <82267@nixpkgs.nixlore.dev> <82267.patch.af7de69849e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82267#discussion_r393647007
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/airscan/default.nix b/pkgs/applications/graphics/sane/backends/airscan/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "alexpevzner";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "05zqq7majj3li3ini9sqb79lcj5fxddr3ycmj1yrfbch6781y7yq";
> +  };
> +
> +  fixupPhase = ''

Avoid overriding phases. Instead, use `preFixup` or `postFixup`.
