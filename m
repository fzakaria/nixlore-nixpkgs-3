From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isolyzer: init at 1.3.0
Date: Thu, 30 Jul 2020 18:29:58 +0000
Message-ID: <84141.rc463191335@nixpkgs.nixlore.dev>
In-Reply-To: <84141.patch.6b806a209772@nixpkgs.nixlore.dev>
References: <84141@nixpkgs.nixlore.dev> <84141.patch.6b806a209772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84141#discussion_r463191335
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/isolyzer/default.nix b/pkgs/tools/cd-dvd/isolyzer/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KBNLresearch";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1fysm05cz0z54apn1p889xhbgjnfwax6fngi05yij5qp2zxqghf9";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [ six ];

```suggestion
  propagatedBuildInputs = with python3.pkgs; [ setuptools six ];
```
