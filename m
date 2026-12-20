From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sun, 20 Dec 2026 23:00:39 +0000
Message-ID: <520196.rc4995469294@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.063fa83802e9@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.063fa83802e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4995469294
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220230039.bdme86ILhyIUGWFM1VsOykaoP7kXOaXcHg-rBVaYUb8@z>

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +  preBuild = ''
> +    npm --prefix $npmRoot run build
> +  '';
> +
> +  # The prebuilt dashboard was not functional
> +  postPatch = ''
> +    rm -rf resurrector/dashboard/static
> +  '';

The order in which these are executed is reversed:


```suggestion
  # The prebuilt dashboard is not functional
  postPatch = ''
    rm -rf resurrector/dashboard/static
  '';
  
  preBuild = ''
    npm --prefix $npmRoot run build
  '';
```
