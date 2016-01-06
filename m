From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python buildout is broken after change to use wheels internally
Date: Wed, 06 Jan 2016 11:40:21 +0000
Message-ID: <12141.c169304851@nixpkgs.nixlore.dev>
In-Reply-To: <12141@nixpkgs.nixlore.dev>
References: <12141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12141#issuecomment-169304851
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found that z3c.autoinclude has copy of setuptools' `find_packages` (it reasoned that it was safer to copy the method than try to import it from setuptools) , which knew nothing about implicit namespace packages. Fixing that made nix-built Plone start.
