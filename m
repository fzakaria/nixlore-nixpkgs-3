From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ignite: init at 0.2.1
Date: Tue, 14 Jan 2020 19:08:09 +0000
Message-ID: <77685.rc366519952@nixpkgs.nixlore.dev>
In-Reply-To: <77685.patch.1dc14208f58c@nixpkgs.nixlore.dev>
References: <77685@nixpkgs.nixlore.dev> <77685.patch.1dc14208f58c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77685#discussion_r366519952
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ignite/default.nix b/pkgs/development/python-modules/ignite/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "15k6dd11yxn4923llcpmw4srl1by5ljhh7aw5pnkn4n4qpywh6cm";
> +  };
> +
> +  checkInputs = [ pytest mock ];
> +
> +  checkPhase = "pytest -k 'not visdom and not tensorboard and not mlflow and not polyaxon' tests/";

kind of hard to parse when all crammed in one line. not really sure if this is much better, but it is a little
```suggestion
  checkPhase = ''
    pytest test/ -k 'not visdom and not tensorboard and not mlflow and not polyaxon'
  '';
```
