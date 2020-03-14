From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ffmpeg-normalize: init at 1.15.7
Date: Sat, 14 Mar 2020 22:10:31 +0000
Message-ID: <82595.rc392623259@nixpkgs.nixlore.dev>
In-Reply-To: <82595.r374757282@nixpkgs.nixlore.dev>
References: <82595@nixpkgs.nixlore.dev> <82595.r374757282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82595#discussion_r392623259
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpeg-normalize/default.nix b/pkgs/development/python-modules/ffmpeg-normalize/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0161939f864e973b11d50170c657baf3e1433147f46c74a74ed5025a822e9a2d";
> +  };
> +
> +  propagatedBuildInputs = [ ffmpeg tqdm ];
> +

at least some guarantee that it works
```suggestion
  checkPhase = ''
    $out/bin/ffmpeg-normalize --help > /dev/null
  '';
```
