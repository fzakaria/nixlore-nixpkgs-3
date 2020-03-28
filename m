From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.roku: init at v4.1
Date: Sat, 28 Mar 2020 23:25:08 +0000
Message-ID: <83582.rc399721769@nixpkgs.nixlore.dev>
In-Reply-To: <83582.patch.53dc9d67513e@nixpkgs.nixlore.dev>
References: <83582@nixpkgs.nixlore.dev> <83582.patch.53dc9d67513e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83582#discussion_r399721769
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/roku/default.nix b/pkgs/development/python-modules/roku/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jcarbaugh";
> +    repo = "python-roku";
> +    rev = "v${version}";
> +    sha256 = "09mq59kjll7gj1srw4qc921ncsm7cld95sbz5v3p2bwmgckpqza7";
> +  };
> +
> +  buildInputs = [ requests ];

```suggestion
  propagatedBuildInputs = [ requests ];
```
