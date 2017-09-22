From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] topydo: 0.9 -> 0.13
Date: Fri, 22 Sep 2017 07:53:56 +0000
Message-ID: <29649.rc140431615@nixpkgs.nixlore.dev>
In-Reply-To: <29649.patch.446f9c96f548@nixpkgs.nixlore.dev>
References: <29649@nixpkgs.nixlore.dev> <29649.patch.446f9c96f548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29649#discussion_r140431615
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -25804,29 +25804,7 @@ EOF
> [...]
> -
> -    meta = {
> -      description = "A cli todo application compatible with the todo.txt format";
> -      homepage = "https://github.com/bram85/topydo";
> -      license = licenses.gpl3;
> -    };
> -  };
> +  topydo = throw "python3Packages.topydo was moved to topydo"; # 2017-09-22

Mhm, this generates the right error message but I have a bad gut feeling I break something else here.
