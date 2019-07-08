From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PYTHONPATH handling in neovim breaks YouCompleteMe
Date: Mon, 08 Jul 2019 15:33:25 +0000
Message-ID: <64048.c509275561@nixpkgs.nixlore.dev>
In-Reply-To: <64048@nixpkgs.nixlore.dev>
References: <64048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64048#issuecomment-509275561
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still has some remaining issues. When opening a python source file, the following message is printed:

> InternalError: The subprocess /usr/bin/python2.7 has crashed (EOFError('Ran out of input'), stderr=b'ImportError: No module named site\n').

(I'm on Ubuntu right now, so I'm fairly sure a python2.7 from the store would have been resolved if I were on NixOS; I think that can be ignored as an orthogonal issue for this report)

`ycmd`'s support for python code completion will still spawn a python2.7 interpreter, which will then crash due to `PYTHONEHOME` pointing at a python3 prefix.

Here's where `ycmd` figures out which python to use:

https://github.com/ycm-core/ycmd/blob/9df8728a90c67191198c37a8b823010bee3143e4/ycmd/completers/python/python_completer.py#L93-L126

See also: https://github.com/ycm-core/YouCompleteMe#configuring-through-vim-options

I think an easy fix will be patching YouCompleteMe to remove the `PYTHONHOME` environment variable before launching `ycmd`.

Again, other plugins and neovim scripts will be subject to similar issues whenever the plugin host launches a python interpreter that doesn't match. Maybe a reasonable solution would be to somehow monkey patch the python subprocess apis in the two python plugin hosts so that any spawned subprocesses don't inherit the plugin environment (the odds that they would utilize any of the packages would seem slim to me). Maybe that would fix more than it would break.
