From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.svgwrite: 1.3.1 -> 1.4
Date: Wed, 27 May 2020 11:07:06 +0000
Message-ID: <89009.rc431036306@nixpkgs.nixlore.dev>
In-Reply-To: <89009.patch.c9e0014c2174@nixpkgs.nixlore.dev>
References: <89009@nixpkgs.nixlore.dev> <89009.patch.c9e0014c2174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89009#discussion_r431036306
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svgwrite/default.nix b/pkgs/development/python-modules/svgwrite/default.nix
> @@ -1,21 +1,26 @@
> [...]
>      repo = "svgwrite";
>      rev = "v${version}";
> -    sha256 = "14wz0y118a5wwfzin6cirr9254p4y825lnrnackihdbpw22gcw11";
> +    sha256 = "15xjz5b4dw1sg3a5k4wmzky4h5v1n937id8vl6hha1a2xj42z2s5";
>    };
>  
> +  # svgwrite requires Python 3.6 or newer
> +  disabled = !isPy3k || pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.6";
```
