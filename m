From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chezmoi: init at 1.3.0
Date: Thu, 07 Feb 2019 10:43:19 +0000
Message-ID: <55368.rc254628619@nixpkgs.nixlore.dev>
In-Reply-To: <55368.patch.a87be72553fb@nixpkgs.nixlore.dev>
References: <55368@nixpkgs.nixlore.dev> <55368.patch.a87be72553fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55368#discussion_r254628619
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/chezmoi/default.nix b/pkgs/tools/misc/chezmoi/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "twpayne";
> +    repo = "chezmoi";
> +    rev = "v${version}";
> +    sha256 = "0dvdjx5khpw62lprn06k271xfc9fdrw4c1q74vd1vffaz60yfd8d";
> +  };
> +

Can we add something like:

```
  buildFlagsArray = [
    "-ldflags=-s -w -X ${goPackagePath}/cmd.version=${version}"
  ];
```

Going by: https://github.com/twpayne/chezmoi/blob/master/.goreleaser.yaml#L11 this should give us a working `--version`
