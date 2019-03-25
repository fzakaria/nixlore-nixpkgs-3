From: "seirios" <seirios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs does not find my home directory on non-nixos (solution: install nscd)
Date: Mon, 25 Mar 2019 10:34:44 +0000
Message-ID: <12335.c476138534@nixpkgs.nixlore.dev>
In-Reply-To: <12335@nixpkgs.nixlore.dev>
References: <12335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12335#issuecomment-476138534
X-GitHub-Login: seirios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue, with no entry in `/etc/passwd` due to the way credentials are managed. After reading [this](https://emacs.stackexchange.com/questions/34022/error-initialization-user-has-no-home-directory), it seems that doing `emacs --user ""` is effectively a solution. This sets `init-file-user` to an empty string, allowing emacs to expand the correct path, instead of `$HOME/~user` which is obviously wrong.
