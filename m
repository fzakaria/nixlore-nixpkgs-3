From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pkgconfig: use same setupHook as pkgconfig
Date: Wed, 13 Feb 2019 18:20:51 +0000
Message-ID: <55722.c463309442@nixpkgs.nixlore.dev>
In-Reply-To: <55722@nixpkgs.nixlore.dev>
References: <55722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55722#issuecomment-463309442
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That discussion is about not putting pkgs.pkg-config into propagatedBuildInputs. It's always a good idea to move things out of propagatedBuildInputs when it can be done. But the oversight in that discussion is that any usage of pythonPackages.pkgconfig essentially requires the build hook from pkgs.pkg-config be present. At the moment that means you have to always depend on both, but I think it's better for pythonPackages.pkgconfig to set the build hook itself.
