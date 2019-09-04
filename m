From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.weechat-otr: init at 1.9.2
Date: Wed, 04 Sep 2019 11:28:54 +0000
Message-ID: <62743.c527860322@nixpkgs.nixlore.dev>
In-Reply-To: <62743@nixpkgs.nixlore.dev>
References: <62743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62743#issuecomment-527860322
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus: Thanks a lot for testing the changes and your feedback.

> can we build this with python3? python2 is gonna be EOL quite soon

Afaik, all WeeChat scripts are using the Python version of the `weechat` package. This packages inherits `pythonPackages`, if not overwritten. In the `all-packages.nix` file there is `pythonPackages = python.pkgs` and `python = python2`.

Thus I think that this is not in the scope of this PR. However, with WeeChat [switching all scripts to Python 3](https://weechat.org/scripts/python3/) for the same deprecation reasons, one should do the same for the nixpkgs. On the other hand, changing `python` to `python3` should do the work for WeeChat - and will likely break a thousand other packages.
