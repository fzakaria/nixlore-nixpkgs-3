From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gst-python: Use correct package set
Date: Mon, 31 Jul 2017 18:27:26 +0000
Message-ID: <27805.r53297999@nixpkgs.nixlore.dev>
In-Reply-To: <27805@nixpkgs.nixlore.dev>
References: <27805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27805#pullrequestreview-53297999
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You best also set `pythonPath = [];` in the expression. Otherwise it won't be able to find the modules with `python.buildEnv`.

Also, because this is a Python library, it should be in `pkgs/development/python-modules`.
