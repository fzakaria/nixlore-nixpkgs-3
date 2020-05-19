From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda cubical
Date: Tue, 19 May 2020 10:13:21 +0000
Message-ID: <76994.rc427188565@nixpkgs.nixlore.dev>
In-Reply-To: <76994.rc427185698@nixpkgs.nixlore.dev>
References: <76994@nixpkgs.nixlore.dev> <76994.rc427185698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76994#discussion_r427188565
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = pname;
> +    owner = "agda";
> +    rev = "v${version}";
> +    sha256 = "07qlp2f189jvzbn3aqvpqk2zxpkmkxhhkjsn62iq436kxqj3z6c2";
> +  };
> +
> +  LC_ALL = "en_US.UTF-8";

Maybe though we haven't run into this problem before. Also this only seems to arise on the haskell building of Everything files and I don't think it is to do with `agda` I'm not sure it is correct to add it to the builder
