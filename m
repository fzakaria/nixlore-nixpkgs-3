From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest_3: fix build
Date: Wed, 10 Jul 2019 01:45:04 +0000
Message-ID: <64445.c509874038@nixpkgs.nixlore.dev>
In-Reply-To: <64445@nixpkgs.nixlore.dev>
References: <64445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64445#issuecomment-509874038
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, I've added `pluggy_0_8`.
pytest_3 tests are failing with pluggy>=0.9, because pluggy made changes to [`PluginManager.load_setuptools_entrypoints`](https://github.com/pytest-dev/pluggy/pull/189); it's not related to the python version
