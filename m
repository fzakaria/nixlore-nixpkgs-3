From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix byobu, closes #14443
Date: Sun, 19 Feb 2017 00:52:08 +0000
Message-ID: <22774.c280886662@nixpkgs.nixlore.dev>
In-Reply-To: <22774@nixpkgs.nixlore.dev>
References: <22774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22774#issuecomment-280886662
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fridh So, BYOBU_PYTHON ends up being blank because the /lib/include/constants.py fails to calculate a valid BYOBU_PYTHON, but the config.py file above has a python in its shebang.

If we just set BYOBU_PYTHON, that stops it from trying to auto detect python in an impure way.

I've tested it now and byobu-config works in a pure or impure shell.

I've squashed all the commits together, and tested this commit some. I hope you don't mind combining your commits into mine like that. If you do I can try to fix it up in a more careful way.
