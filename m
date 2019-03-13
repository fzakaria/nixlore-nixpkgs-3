From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.weboob: fix build
Date: Wed, 13 Mar 2019 02:31:08 +0000
Message-ID: <57555.rc264955230@nixpkgs.nixlore.dev>
In-Reply-To: <57555.patch.ada3fa39657d@nixpkgs.nixlore.dev>
References: <57555@nixpkgs.nixlore.dev> <57555.patch.ada3fa39657d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57555#discussion_r264955230
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weboob/default.nix b/pkgs/development/python-modules/weboob/default.nix
> @@ -40,6 +40,8 @@ in buildPythonPackage rec {
>      }; p' weboob/browser/browsers.py weboob/browser/pages.py
>    '';

Can you add comment like?
```code
# Would fail with `Could not find executable: pyuic5`.
# That executable will be looked up from an environment variable
# in this format when available
# 
# See: https://git.weboob.org/weboob/weboob/blob/1.3/setup.py#L32
```
