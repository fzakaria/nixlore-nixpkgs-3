From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROOT 6.18.04 requires clang++?
Date: Thu, 26 Dec 2019 02:01:10 +0000
Message-ID: <76365.c568948349@nixpkgs.nixlore.dev>
In-Reply-To: <76365@nixpkgs.nixlore.dev>
References: <76365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76365#issuecomment-568948349
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having a similar problem with one of my editor's plugins: `coc.nvim`. It has a python language server plugin, which uses `jedi` for auto-completion. When I use my editor, neovim, to edit any python file, a pop-up window would appear, asking me to install Python 3. But then auto-complete feature works without problem.

I think you need to file a separate issue for this. We are usually hardcoding paths where it makes sense. For example, we would replace `#!/usr/bin/env python3` with a full path to the interpreter like `/nix/store/<hash>-python3.7/bin/python3`, so that executable written in python3 still works. But if there are cases where we would prefer to have late-binding. For example, we would not hardcode a path to "python3" into a build tool (like pip) if we expect a user to be able to chose their interpreter without rebuilding the said tool. In this case the late binding is controlled by the value of the `PATH` variable, which for you contains a broken python3 that is shipped by Apple.

I studied the ROOT case and confirmed that it runs clang++:
```
\-+= bin/root -l -b -q
  \-+- bin/root.exe -splash -l -b -q
    \-+- sh -c LC_ALL=C clang++  -O2 -DNDEBUG -xc++ -E -v /dev/null 2>&1 >/dev/null | awk '/^#include </,/^End of search/{if (!/^#include </ && !/^End of search/){ print }}' | GREP_OPTIONS= grep -E "(c|g)\+\+"
      \-+- /bin/sh clang++ -O2 -DNDEBUG -xc++ -E -v /dev/null
```
This one is used to get defined macros for the current compiler. Probably is called from here: https://github.com/root-project/root/blob/8e35e6f98af39b80e630fb6cc4a50dcf5d742443/interpreter/cling/lib/Interpreter/CIFactory.cpp#L109

Overall, in this case I don't think it makes sense to hardcode the path to a compiler into the ROOT. I can't say anything about your issue with jedi, that might be a bug.
