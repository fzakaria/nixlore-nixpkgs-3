From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pysolfc: 2.6.4 -> 2.8.0
Date: Tue, 24 Mar 2020 18:17:38 +0000
Message-ID: <82183.rc397366214@nixpkgs.nixlore.dev>
In-Reply-To: <82183.patch.98358f42bdc1@nixpkgs.nixlore.dev>
References: <82183@nixpkgs.nixlore.dev> <82183.patch.98358f42bdc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82183#discussion_r397366214
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysol_cards/default.nix b/pkgs/development/python-modules/pysol_cards/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.8.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0w0waj7r1kqlpic6g3pyg4208i393gc0zxb6n6k0vqhm6nivdcs5";
> +  };
> +
> +  propagatedBuildInputs = with python.pkgs; [ pbr random2 six ];

```suggestion
  propagatedBuildInputs = [ pbr random2 six ];
```
