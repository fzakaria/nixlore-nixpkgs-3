From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 3
Date: Thu, 28 May 2020 21:01:36 +0000
Message-ID: <87726.c635605656@nixpkgs.nixlore.dev>
In-Reply-To: <87726@nixpkgs.nixlore.dev>
References: <87726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87726#issuecomment-635605656
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, yes the variable was still to be found inside the class file (might be debugging information). Locally, I made this change which made the tests pass again:
```diff
-          --replace '+ pythonShebang' "+ \"#!${python3}/bin/python\"" \
+          --replace '#!/usr/bin/env " + pythonExecutableName' "#!${python3}/bin/python\"" \
```
So instead of replacing the `pythonShebang` variable where it is used, I am replacing its value when it is initialized. Which kind of makes introducing the variable in the first place a bit useless... What do you think @kalbasit ?

My first attempt actually was to replace the original code spanning multiple lines, but that did not work since I tried to use globbing, probably.

(since the replacement is really only applicable in that one file, I'll probably introduce a single replaceInPlace call instead to avoid all these "WARNING: pattern '+ pythonShebang' doesn't match anything in file '" warnings)
