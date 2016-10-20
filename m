From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tensorflowcudnn
Date: Thu, 20 Oct 2016 17:22:22 +0000
Message-ID: <19701.rc84333640@nixpkgs.nixlore.dev>
In-Reply-To: <19701.rc84293654@nixpkgs.nixlore.dev>
References: <19701@nixpkgs.nixlore.dev> <19701.rc84293654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19701#discussion_r84333640
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14066,11 +14066,11 @@ in modules // {
>    };
>  
>    mock = buildPythonPackage (rec {
> -    name = "mock-1.3.0";
> +    name = "mock-2.0.0";

Do you know how to test this? I run

```
nox-review pr 19701
```

but it fails for all kinds of unrelated reasons. E.g. 

```
error: build of ‘/nix/store/z7gskp44ag26ydi2ydyd29ng2vydkhz9-android-sdk-25.2.2.drv’ failed
```
