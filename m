From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: strip embedded file name
Date: Sat, 25 Nov 2017 10:32:35 +0000
Message-ID: <31080.c346932305@nixpkgs.nixlore.dev>
In-Reply-To: <31080@nixpkgs.nixlore.dev>
References: <31080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31080#issuecomment-346932305
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the namespace packages, there are two solutions I could think of:
1. have an attribute, e.g. `namespaces = [ "backports" ];`. `buildPythonPackage` could remove the `__init__.py`, and `buildEnv` uses the info to create a `__init__.py` when it does the integration;
2. create a hook that removes `__init__.py` and provides a `__init__.py` itself.
