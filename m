From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: fix build with cudatoolkit 10.2
Date: Sun, 05 Jan 2020 11:47:35 +0000
Message-ID: <76945.rc363087511@nixpkgs.nixlore.dev>
In-Reply-To: <76945.patch.9a982d354049@nixpkgs.nixlore.dev>
References: <76945@nixpkgs.nixlore.dev> <76945.patch.9a982d354049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76945#discussion_r363087511
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -124,6 +124,9 @@ let
>          sha256 = "077cpj0kzyqxzdya1dwh8df17zfzhqn7c685hx6iskvw2979zg2n";
>        })
>        ./lift-gast-restriction.patch
> +
> +      # cuda 10.2 does not have "-bin2c-path" option anymore

```suggestion
      # cuda 10.2 does not have "-bin2c-path" option anymore
      # https://github.com/tensorflow/tensorflow/issues/34429
```
