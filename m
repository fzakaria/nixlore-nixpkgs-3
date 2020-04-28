From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remarkable-mouse: init at 5.2.1
Date: Tue, 28 Apr 2020 16:34:37 +0000
Message-ID: <85899.rc416758172@nixpkgs.nixlore.dev>
In-Reply-To: <85899.patch.a3c6bf8c9514@nixpkgs.nixlore.dev>
References: <85899@nixpkgs.nixlore.dev> <85899.patch.a3c6bf8c9514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85899#discussion_r416758172
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix b/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "5.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1hlgv86r85l6bh90srphpkg4j70873mx3gq2bg0nc1m925qnw5wd";
> +  };
> +
> +  propagatedBuildInputs = with pythonPackages; [ screeninfo paramiko pynput libevdev ];

```suggestion
  propagatedBuildInputs = with python3Packages; [ screeninfo paramiko pynput libevdev ];
```
