From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgcli: 1.11.0 -> 2.0.0
Date: Sat, 10 Nov 2018 03:01:44 +0000
Message-ID: <49853.c437553289@nixpkgs.nixlore.dev>
In-Reply-To: <49853@nixpkgs.nixlore.dev>
References: <49853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49853#issuecomment-437553289
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I had a second look at your PR. As far as I can tell the main intention is still to bump `pgcli` to 2.0, right? In this case I'd default `prompt_toolkit` to v1 for now and wait until all applications moved (it seems as there's a bit to do when performing the upgrade in a Python application) and update the expression later. Actually doing the upgrade for `prompt_tools` may take some extra-effort. With this idea you'd only have two (re)builds: the build of `prompt_tools` and the rebuild of `pgcli`.

Additionally, I observed that the sandboxed build of `xonsh` is broken on your branch as you enabled the testcases `test_printname` and `test_sourcefile`. They internally reference `/usr/bin/env` and seem to rely on an impure state of a system :)
