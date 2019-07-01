From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PYTHONPATH handling in neovim breaks YouCompleteMe
Date: Mon, 01 Jul 2019 19:19:20 +0000
Message-ID: <64048.c507391112@nixpkgs.nixlore.dev>
In-Reply-To: <64048@nixpkgs.nixlore.dev>
References: <64048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64048#issuecomment-507391112
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a couple resolutions that come to mind:

* Build `ycmd` with python3, so that the `import site` works... though only if the `ycmd` executable uses the exact same version of python3 as the plugin host, and that may not necessarily be the case.
* Patch `YouCompleteMe` to unset the `PYTHONHOME` environment variable before starting `ycmd`. That would fix this case, but that does nothing to solve the general case of a nvim python plugin executing a python script with another python interpreter.
