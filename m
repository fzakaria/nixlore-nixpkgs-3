From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] buildPythonPackage: use wheels internally
Date: Mon, 04 Jan 2016 19:21:27 +0000
Message-ID: <11086.c168776234@nixpkgs.nixlore.dev>
In-Reply-To: <11086@nixpkgs.nixlore.dev>
References: <11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11086#issuecomment-168776234
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still struggling with namespace packages after this change to use wheels internally.

In short, why does namespaces work when package with namespace packages (e.g. zope.deprecation) is in PYTHONPATH, but fail when the same path is added into sys.path? @domenkozar @cillianderoiste 

Particularly, all zc.buildout generated scripts with /nix/store paths are broken because of this.

**Update:** Is this different from the known setuptools issue? As a workaround, using wrapProgram for buildout generated scripts would make namespaced packages directly importable (because wrapProgram would generated PYTHONPATH and sys.path in scripts have no longer any effect). Yet, because setuptools is still broken, e.g. zope.configuration fails to find packages.

Added a new buildout specific issue for discussion https://github.com/NixOS/nixpkgs/issues/12141.
