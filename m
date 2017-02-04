From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ycmd fails to work with Atom you-complete-me plugin due to wrapper script
Date: Sat, 04 Feb 2017 20:39:43 +0000
Message-ID: <14349.c277475902@nixpkgs.nixlore.dev>
In-Reply-To: <14349@nixpkgs.nixlore.dev>
References: <14349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14349#issuecomment-277475902
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue with the vscode ycmd plugin (https://github.com/richard1122/vscode-youcompleteme).

Setting the following as the "python interpreter" as suggested above does not work (instead just moves the error to another one of these bash in python wrappers that is imported somewhere else).

```
#! /usr/bin/env bash

eval exec $1/__main__.py "${@:2}"
```

What can be done here? This bash in python stuff does not feel super robust to me, as clearly the assumption that these scripts will not be executed by the python interpreter does not always hold. 

My first thought would be to simply wrap the bash calls in a `subprocess.call()`? so the script can also be executed as python, or is that horribly naive?

Anyway, super happy to do some work to get this fixed, but really have no idea where to start, so any tips / advice would be very much appreciated :) 

Relevant error logs / code snippets in this gist: https://gist.github.com/xwvvvvwx/bbf8bfe5979a422d7926bd0e802ad33b
