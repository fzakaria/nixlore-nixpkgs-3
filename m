From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Codebraid: init at 0.5.0-unstable-2019-12-11
Date: Thu, 20 Feb 2020 04:43:05 +0000
Message-ID: <80536.rc381746668@nixpkgs.nixlore.dev>
In-Reply-To: <80536.patch.0e00d55510a1@nixpkgs.nixlore.dev>
References: <80536@nixpkgs.nixlore.dev> <80536.patch.0e00d55510a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80536#discussion_r381746668
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/codebraid/default.nix b/pkgs/tools/misc/codebraid/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "gpoore";
> +    repo = pname;
> +    rev = "fac1b29";
> +    sha256 = "0ldfrkkip7i1fdyz1iydyik3mhm0xv0jvxnl37r7g707dl38vf3h";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ bespon ];
> +

```suggestion
  # unfortunately upstream doesn't contain tests
  checkPhase = ''
    $out/bin/codebraid --help > /dev/null
  '';
```
