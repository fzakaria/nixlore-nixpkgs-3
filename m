From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stups: init at 1.1.21
Date: Wed, 13 Nov 2019 01:57:01 +0000
Message-ID: <71389.rc345536800@nixpkgs.nixlore.dev>
In-Reply-To: <71389.patch.95a88e204484@nixpkgs.nixlore.dev>
References: <71389@nixpkgs.nixlore.dev> <71389.patch.95a88e204484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71389#discussion_r345536800
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stups-zign/default.nix b/pkgs/development/python-modules/stups-zign/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    stups-tokens
> +    stups-cli-support
> +  ];
> +
> +  preBuild = "

```suggestion
  preCheck = "
    export HOME=$TMPDIR
  '';
```
