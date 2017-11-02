From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py3exiv2: init at 0.2.1
Date: Thu, 02 Nov 2017 18:31:54 +0000
Message-ID: <30993.rc148623058@nixpkgs.nixlore.dev>
In-Reply-To: <30993.patch.95d6424e9ab8@nixpkgs.nixlore.dev>
References: <30993@nixpkgs.nixlore.dev> <30993.patch.95d6424e9ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30993#discussion_r148623058
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -232,6 +232,8 @@ in {
>  
>    pyexiv2 = if (!isPy3k) then callPackage ../development/python-modules/pyexiv2 {} else throw "pyexiv2 not supported for interpreter ${python.executable}";
>  
> +  py3exiv2 = if (isPy3k) then callPackage ../development/python-modules/py3exiv2 {} else throw "py3exiv2 not supported for interpreter ${python.executable}";

The `disabled` parameter exists for this purpose.
