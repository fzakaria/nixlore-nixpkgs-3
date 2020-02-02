From: "gomain" <gomain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'Permission denied' error when 'postBuild' script create file in '$out/share/bash-completion/completions/'
Date: Sun, 02 Feb 2020 16:46:37 +0000
Message-ID: <78990.c581153497@nixpkgs.nixlore.dev>
In-Reply-To: <78990@nixpkgs.nixlore.dev>
References: <78990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78990#issuecomment-581153497
X-GitHub-Login: gomain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gomain This has to do with how `buildEnv` works. If you add "ls -la $out" you will see that "$out/share" is a symlink to /nix/store/afd141s2x5qq3vi5l2v46wziycxpskzy-tmux-2.7 which is immutable.

Thanks for pointing this out. 'tmux' indeed created a symlink `$out/share/bash-completion` pointing to some `/nix/store/*-tmux-3.0a/share/bash-completion`. That explains why I can't create files there.

Would greatly appreciate if you could point me in the right direction here. I basically want to declare all my programs and env setup in a single place. Something I can take with me and rerun on multiple machines/users.

Anyway, thanks a lot.
