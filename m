From: "jonashaag" <jonashaag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feed2mail: init at 2020-03-10
Date: Wed, 20 Jan 2021 15:48:12 +0000
Message-ID: <82268.rc561069651@nixpkgs.nixlore.dev>
In-Reply-To: <82268.rc559261010@nixpkgs.nixlore.dev>
References: <82268@nixpkgs.nixlore.dev> <82268.rc559261010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82268#discussion_r561069651
X-GitHub-Login: jonashaag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/feed2mail/default.nix b/pkgs/tools/misc/feed2mail/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jonashaag";
> +    repo = pname;
> +    rev = "facd4d207bd7332f06b46b59a190710affa6c493";
> +    sha256 = "0md75l93s03zxza8gmlqa9a9z88474wkk33h84wd7p9f91gvi0k3";
> +  };
> +
> +  propagatedBuildInputs = with python2Packages; [ html2text feedparser ];

The package is still Python 2 only. I use it with Docker now so that I don't have to port the code to Python 3. I don't plan to port the code anytime soon. Happy to review and merge any PRs though!
