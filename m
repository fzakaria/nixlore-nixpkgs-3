From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'Permission denied' error when 'postBuild' script create file in '$out/share/bash-completion/completions/'
Date: Sat, 01 Feb 2020 06:02:46 +0000
Message-ID: <78990.c580998079@nixpkgs.nixlore.dev>
In-Reply-To: <78990@nixpkgs.nixlore.dev>
References: <78990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78990#issuecomment-580998079
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gomain This has to do with how `buildEnv` works. If you add "ls -la $out" you will see that "$out/share" is a symlink to /nix/store/afd141s2x5qq3vi5l2v46wziycxpskzy-tmux-2.7 which is immutable.
