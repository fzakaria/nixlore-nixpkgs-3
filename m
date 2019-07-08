From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PYTHONPATH handling in neovim breaks YouCompleteMe
Date: Mon, 08 Jul 2019 15:42:04 +0000
Message-ID: <64048.c509279001@nixpkgs.nixlore.dev>
In-Reply-To: <64048@nixpkgs.nixlore.dev>
References: <64048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64048#issuecomment-509279001
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the environment variable (and perhaps restoring it after) here should do the trick: https://github.com/ycm-core/YouCompleteMe/blob/04c3505129cd80b92f1b6177dca8aecc55cb0760/python/ycm/youcompleteme.py#L187
