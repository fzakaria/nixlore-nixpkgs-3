From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2,libxslt: fix pythonSupport=false override
Date: Thu, 02 Apr 2020 07:08:14 +0000
Message-ID: <83737.rc402095430@nixpkgs.nixlore.dev>
In-Reply-To: <83737.rc402079664@nixpkgs.nixlore.dev>
References: <83737@nixpkgs.nixlore.dev> <83737.rc402079664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83737#discussion_r402095430
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
> @@ -3,9 +3,6 @@
>  , pythonSupport ? stdenv.buildPlatform == stdenv.hostPlatform
>  }:
>  
> -assert pythonSupport -> python != null;

Actually, I am not correct. It does prevent a deep override:
```
with import ./. {
  config = {
    packageOverrides = pkgs: {
      python2 = null;
      python3 = null;
      libxslt = pkgs.libxslt.override { pythonSupport = false; };
    };
  };
};

libxslt
```

And I, actually, use those myself sometimes.
