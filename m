From: "jcpetruzza" <jcpetruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: support for adding plugins
Date: Sat, 27 Jun 2020 19:14:25 +0000
Message-ID: <61385.c650606854@nixpkgs.nixlore.dev>
In-Reply-To: <61385@nixpkgs.nixlore.dev>
References: <61385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61385#issuecomment-650606854
X-GitHub-Login: jcpetruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eraserhd Thanks for adding support for kakoune plugins! I'm trying to use this feature but I'm running into an issue: plugins are sourced *after* one's `kakrc`. This is problematic imo since then one can't require/start/configure those plugins (e.g. the latest `kak-powerline` defines a `powerline-start` command that one needs to run explicitly to activate it).

The source of the problem seems to be the wrapper script, that runs `kak -E "source ../share/kak/plugins.kak" ...`, since the arguments of `-E` will get executed after all rc scripts were executed.

IIUC, the idea was to avoid rebuilding kakoune when the selected plugins change; could this be achieved in some other way? E.g. by using symlinks to the outputs of `kakoune-unwrapped` but changing `$out/share/kak/autoload` to contain both kakoune's rc scripts and the plugins?
