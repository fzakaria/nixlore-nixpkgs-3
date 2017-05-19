From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ansible: Module maven_artifact.py missing dependency
Date: Fri, 19 May 2017 15:17:27 +0000
Message-ID: <25869.c302731260@nixpkgs.nixlore.dev>
In-Reply-To: <25869@nixpkgs.nixlore.dev>
References: <25869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25869#issuecomment-302731260
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh In this case, it's not executable (although it does have a shebang), and hence not touched by `wrapPythonProgramsIn`. And actually, I'm not sure if it's run as a script after all, there seems to be some custom logic how these modules are loaded (including parsing the actual `PYTHONPATH`, see lib/python2.7/site-packages/ansible/executor/module_common.py in `$out`).

So I think in this case [your proposal](https://github.com/NixOS/nixpkgs/issues/24263#issuecomment-302677702) in #24263 of patching the scripts would have to be extended to non-executable modules, or offer an API for the `ansible` nixpkgs module to patch these files directly.

And for my understanding, one more question: Why was `$PYTHONPATH` abandoned in the first place?
