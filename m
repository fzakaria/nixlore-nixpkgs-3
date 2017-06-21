From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add my .vimrc straight to config file?
Date: Wed, 21 Jun 2017 20:57:19 +0000
Message-ID: <26754.c310203033@nixpkgs.nixlore.dev>
In-Reply-To: <26754@nixpkgs.nixlore.dev>
References: <26754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26754#issuecomment-310203033
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vim_configurable reads /etc/vimrc (perhaps all vims from nixpkgs do that, but I didn't test it), so you should be able to do something like ```environment.etc."vimrc".source = ./myvimrc;```.

There are also ways to bundle a vimrc file with a specific vim package, if you look for "vim" in nixpkgs. That way you don't have to use the global /etc/vimrc, but on the other hand it requires more up front setup.
