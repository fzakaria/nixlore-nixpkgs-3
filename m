From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pythonPackages.vcard: init at 0.13.0
Date: Wed, 21 Aug 2019 06:58:22 +0000
Message-ID: <66738.rc316023825@nixpkgs.nixlore.dev>
In-Reply-To: <66738.rc315142907@nixpkgs.nixlore.dev>
References: <66738@nixpkgs.nixlore.dev> <66738.rc315142907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66738#discussion_r316023825
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6157,6 +6157,8 @@ in {
>  
>    stringcase = callPackage ../development/python-modules/stringcase { };
>  
> +  vcard = callPackage ../tools/text/vcard { };

Thank you for reviewing! I think I've taken care of this; could you please check?

As a side note, after adding `disabled = isPy27` and changing `with python3Packages` to `with pythonPackages` (because otherwise it's specified twice that it's a Python 3 package) I get this error:

> error: vcard-0.13.0 not supported for interpreter python2.7

Is this intentional? Do I need to specify twice that it's Python 3 only?
