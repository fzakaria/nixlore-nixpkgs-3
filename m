From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorz: init at 1.0.3
Date: Thu, 20 Feb 2020 06:40:44 +0000
Message-ID: <80188.rc381805645@nixpkgs.nixlore.dev>
In-Reply-To: <80188.patch.b560a70c9442@nixpkgs.nixlore.dev>
References: <80188@nixpkgs.nixlore.dev> <80188.patch.b560a70c9442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80188#discussion_r381805645
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colorz/default.nix b/pkgs/tools/misc/colorz/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "0ghd90lgplf051fs5n5bb42zffd3fqpgzkbv6bhjw7r8jqwgcky0";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ pillow scipy ];
> +

be nice to have some sanity check that pillow and scipy are imported correctly
```suggestion
  checkPhase = ''
    $out/bin/colorz --help > /dev/null
  '';
```
