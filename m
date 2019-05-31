From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2018.12.1 -> 2019.6.22090
Date: Fri, 31 May 2019 02:39:27 +0000
Message-ID: <55149.r244106947@nixpkgs.nixlore.dev>
In-Reply-To: <55149@nixpkgs.nixlore.dev>
References: <55149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55149#pullrequestreview-244106947
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

To me this would be a perfectly fine first take. 

It would be better were the language server part be moved out to its own file but even from the pt of view of its developers, this really has only been tested against vscode.

Tested the changes with a project of mine and it seems to work fine as first glance (test discovery, debugging, symbols, linting integration). 

So [Approved with Suggestions](http://neilmitchell.blogspot.com/2019/04/code-review-approve-with-suggestions.html) (**Not yet**).

UPDATE: It might be wise to wait and test this a little bit more before merging. With some more complex projects the language server seem to have trouble finding some modules when running pytest test discovery which are properly discovered when running `pytest --collect-only` from the same environment. Seems related to the isort issue above.

UPDATE2: Alright, it seems that the extensions changed quite a bit in how it works with environments. Activating the environment by **selecting the interpreter from the status bar** did the trick. For some reason, when there is a single environment, vscode does not automatically activate this environment even though your interpreter setting is explicitly set to `"python.pythonPath": "python"`. This change seems to have been persisted somewhere (most likely in one of the cache directory under `~/.config/Code`) as it did work out of the box after reloading vscode. I hope this cache won't stick with an old interpreter once I update my nix environment... Might be related to the following doc fragment:

-  [environments-and-terminal-windows](https://code.visualstudio.com/docs/python/environments#_environments-and-terminal-windows)

   >  However, launching VS Code from a shell in which a certain Python
   >  environment is activated **does not automatically activate that
   >  environment** in the default integrated terminal.

Might be of interest for other nix users:

 -  [manually-specify-an-interpreter](https://code.visualstudio.com/docs/python/environments#_manually-specify-an-interpreter)

     >  You can use an environment variable in the path setting using the
     >  syntax ${env:VARIABLE}. For example, if you've created a variable
     >  named PYTHON_INSTALL_LOC with a path to an interpreter, you can then
     >  use the following setting value:

     >  ```
     >  "python.pythonPath": "${env:PYTHON_INSTALL_LOC}",
     >  ```

     >  By using an environment variable, you can easily transfer a project
     >  between operating systems where the paths are different, just be
     >  sure to set the environment variable on the operating system first.

UPDATE 3: It would seem that this is **not totally functional yet**. When I attempt to use the "Microsoft Python Analysis Engine" instead of "Jedi" for intelliSense by setting `"python.jediEnabled": false`, I get a **"The Python Tool Server crashed 5 times in the last 3 minutes" error notification.** and nothing works anymore. @eadwu : Did you test with `"python.jediEnabled": false` ?

Reviewed-by: jraygauthier <jraygauthier@users.noreply.github.com>
