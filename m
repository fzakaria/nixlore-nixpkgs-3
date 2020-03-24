From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pysolfc: 2.6.4 -> 2.8.0
Date: Tue, 24 Mar 2020 18:20:37 +0000
Message-ID: <82183.rc397368064@nixpkgs.nixlore.dev>
In-Reply-To: <82183.patch.98358f42bdc1@nixpkgs.nixlore.dev>
References: <82183@nixpkgs.nixlore.dev> <82183.patch.98358f42bdc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82183#discussion_r397368064
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysol_cards/default.nix b/pkgs/development/python-modules/pysol_cards/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "0w0waj7r1kqlpic6g3pyg4208i393gc0zxb6n6k0vqhm6nivdcs5";
> +  };
> +
> +  propagatedBuildInputs = with python.pkgs; [ pbr random2 six ];
> +
> +  ## Need to fix test deps, relies on stestr and a few other packages that aren't available on nixpkgs
> +  #checkInputs = with python.pkgs; [ pbr testtools stestr ];
> +  doCheck = false;

I believe stestr suites are also able to be ran with pytest.
```suggestion
  ## Need to fix test deps, relies on stestr and a few other packages that aren't available on nixpkgs
  checkInputs = [ testtools pytest ];
  doCheck = "pytest";
```
