From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The pythonFull vs. python distinction causes (me) a lot of pain
Date: Thu, 06 Oct 2016 09:45:32 +0000
Message-ID: <19255.c251915500@nixpkgs.nixlore.dev>
In-Reply-To: <19255@nixpkgs.nixlore.dev>
References: <19255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19255#issuecomment-251915500
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it would be nice to get rid of `pythonFull`. The use of multiple outputs in most of the dependencies already makes it less painful to have those dependencies, e.g. `readline` support no longer increases the Python closure that much. So the need for the `python` / `pythonFull` distinction is less than it used to be.

However, the big remaining problem is the TCL/TK dependency, which does increase the closure size a lot. One solution would be to move the TCL/TK Python bindings to a separate output (e.g. `python.tcltk`), so TCL/TK would be a build-time dependency of every Python user but not necessarily a runtime dependency.
