From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python buildout is broken after change to use wheels internally
Date: Tue, 05 Jan 2016 17:57:22 +0000
Message-ID: <12141.c169081793@nixpkgs.nixlore.dev>
In-Reply-To: <12141@nixpkgs.nixlore.dev>
References: <12141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12141#issuecomment-169081793
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Thanks. I got `overrideDerivation` working and zc.buildout-nix works now as expected.

About namespaces. For me it seems that there is no solution in sight for setuptools. Using PYTHONPATH instead of sys.path would work some use-case, but still everything using setuptools API would probably stay broken.

Do you think it would be possible to prevent wheel from excluding namespace **init**.py-files in bdist_wheel? (And is there still more code in PIP for preventing to install them?)
