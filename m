From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: init at 2020.09
Date: Tue, 06 Oct 2020 01:41:22 +0000
Message-ID: <86894.rc499960550@nixpkgs.nixlore.dev>
In-Reply-To: <86894.rc499901806@nixpkgs.nixlore.dev>
References: <86894@nixpkgs.nixlore.dev> <86894.rc499901806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86894#discussion_r499960550
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "koreader";
> +  version = "2020.09";
> +
> +  src = fetchurl {
> +    url =
> +      "https://github.com/koreader/koreader/releases/download/v${version}/koreader-${version}-amd64.deb";
> +    sha256 = "12kiw3mw8g8d9fb8ywd4clm2bgblhq2gqcxzadwpmf0wxq7p0v8z";
> +  };

As far as I know, `fetchGitHub` only suports fetching a repo. I am fetching a release. I was not able to build koreader from the source file. For the time being, I just used the released deb file.
