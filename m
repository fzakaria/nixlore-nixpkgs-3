From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-raster: Improve django version support
Date: Mon, 01 Oct 2018 08:01:25 +0000
Message-ID: <47484.c425820947@nixpkgs.nixlore.dev>
In-Reply-To: <47484@nixpkgs.nixlore.dev>
References: <47484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47484#issuecomment-425820947
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ll add a comment shortly.

My other option was to throw an exception with a message somewhere

```nix
if stdenv.lib.versionOlder django.version "2.0"
then throw "django-raster only supports Django >= 2.0. Consider overriding the pythonPackage set to use django_2_1"
else
buildPythonPackage {
  …
}
```
