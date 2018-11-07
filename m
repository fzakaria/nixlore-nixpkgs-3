From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgcli: 1.11.0 -> 2.0.0
Date: Wed, 07 Nov 2018 13:57:40 +0000
Message-ID: <49853.r172498600@nixpkgs.nixlore.dev>
In-Reply-To: <49853@nixpkgs.nixlore.dev>
References: <49853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49853#pullrequestreview-172498600
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Especially major bumps of Python modules in `nixpkgs` are unfortunately quite error-prone.
I identified the following packages that seem to break with `prompt_toolkit` bumped to 2.x:

* `pkgs.haxor-news`
* `pkgs.pythonPackages.ptpython`
* `pkgs.xonsh` (`pygments` is missing, this **may** be happening because of the removed `pygments` in `prompt_tools`, but in that case it's certainly an issue of `xonsh`)
* `pkgs.python3Packages.jupyterhub` (same as above)

It would be great if you could fix these packages (or provide `pythonPackages.prompt_tools` and `pythonPackages.prompt_tools2` temporarily until all affected packages support v2).

Feel free to ping me if I can help you :)
