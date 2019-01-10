From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 20:01:50 +0000
Message-ID: <53769.rc246902260@nixpkgs.nixlore.dev>
In-Reply-To: <53769.rc246889330@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev> <53769.rc246889330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769#discussion_r246902260
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bftools/default.nix b/pkgs/applications/science/biology/bftools/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchurl {
> +    url = "http://downloads.openmicroscopy.org/bio-formats/${version}/artifacts/bftools.zip";
> +    sha256 = "02x8p07z7js41kgiblkr9k8v9v4ka8rm7pg3f1vy9s5p6hmpfvnx";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ./* $out/

There are a number of other .sh files, and one .jar file, and the executable expect to be in the same directory. Didn't think that all these files should go in bin? Let me know

Here are the unzipped files:
```
-rw-r--r--  1 tyler tyler 2.1K Jul  3  2018 bf.bat
-rwxr-xr-x  1 tyler tyler  374 Jul  3  2018 bfconvert
-rw-r--r--  1 tyler tyler  298 Jul  3  2018 bfconvert.bat
-rwxr-xr-x  1 tyler tyler 2.1K Jul  3  2018 bf.sh
-rw-r--r--  1 tyler tyler  31M Sep  3 10:51 bioformats_package.jar
-rw-r--r--  1 tyler tyler 1.2K Jul  3  2018 config.bat
-rw-r--r--  1 tyler tyler 1.1K Jul  3  2018 config.sh
-rwxr-xr-x  1 tyler tyler  375 Jul  3  2018 domainlist
-rw-r--r--  1 tyler tyler  299 Jul  3  2018 domainlist.bat
-rwxr-xr-x  1 tyler tyler  379 Jul  3  2018 formatlist
-rw-r--r--  1 tyler tyler  303 Jul  3  2018 formatlist.bat
-rwxr-xr-x  1 tyler tyler 1.5K Jul  3  2018 ijview
-rw-r--r--  1 tyler tyler 1.3K Jul  3  2018 ijview.bat
-rw-r--r--  1 tyler tyler  12K Jan 10 11:59 .ijview.swp
-rw-r--r--  1 tyler tyler  281 Jul  3  2018 logback.xml
-rwxr-xr-x  1 tyler tyler  401 Jul  3  2018 mkfake
-rw-r--r--  1 tyler tyler  319 Jul  3  2018 mkfake.bat
-rwxr-xr-x  1 tyler tyler  428 Jul  3  2018 showinf
-rw-r--r--  1 tyler tyler  358 Jul  3  2018 showinf.bat
-rwxr-xr-x  1 tyler tyler  418 Jul  3  2018 tiffcomment
-rw-r--r--  1 tyler tyler  348 Jul  3  2018 tiffcomment.bat
-rwxr-xr-x  1 tyler tyler  356 Jul  3  2018 xmlindent
-rw-r--r--  1 tyler tyler  280 Jul  3  2018 xmlindent.bat
-rwxr-xr-x  1 tyler tyler  352 Jul  3  2018 xmlvalid
-rw-r--r--  1 tyler tyler  276 Jul  3  2018 xmlvalid.bat
```
