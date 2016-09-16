From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix for python environment
Date: Fri, 16 Sep 2016 15:33:27 +0000
Message-ID: <18667.c247632045@nixpkgs.nixlore.dev>
In-Reply-To: <18667@nixpkgs.nixlore.dev>
References: <18667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18667#issuecomment-247632045
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We stopped using `PYTHONPATH` recently (see #17749 for reasons). Instead you need to use `wrapPythonPrograms` to patch Python scripts. I see `buildbot` already uses `buildPythonApplication` (which should do the right thing); this suggests that some scripts are left unpatched for some reason. If so, you'd need to patch them by yourself using `patchPythonScript path/to/script/entry/point.py`.
