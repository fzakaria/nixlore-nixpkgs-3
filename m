From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.ijson: 2.3 -> 2.4
Date: Tue, 18 Jun 2019 09:55:32 +0000
Message-ID: <63365.rc294707718@nixpkgs.nixlore.dev>
In-Reply-To: <63365.patch.6b3d2a12696d@nixpkgs.nixlore.dev>
References: <63365@nixpkgs.nixlore.dev> <63365.patch.6b3d2a12696d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63365#discussion_r294707718
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ijson/default.nix b/pkgs/development/python-modules/ijson/default.nix
> @@ -2,11 +2,11 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "0x7l9k2dvxzd5mjgiq15nl9b0sxcqy1cqaz744bjwkz4z5mrypzg";
> +    sha256 = "135rwh7izzmj4lwkrfb9xw4ik0gcwjz34ygnmx3vyvki2xbbp2xp";
>    };
>  
>    doCheck = false; # something about yajl

```suggestion
  # Remove yajl backends
  patchPhase = ''
    rm ijson/backends/yajl*.py
  '';
```
