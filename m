From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mlocate incorrectly warns about lack of user support
Date: Tue, 04 Feb 2020 21:55:38 +0000
Message-ID: <30864.c582134498@nixpkgs.nixlore.dev>
In-Reply-To: <30864@nixpkgs.nixlore.dev>
References: <30864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30864#issuecomment-582134498
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warning is correct, but the wording is misleading. What it’s trying to warn you is not that `locate` will only run as `root`, but rather that `updatedb` will run as `root`.

You can prevent the warning from being shown (with no other effect) by explicitly requesting that `updatedb` run as `root` with `services.locate.localuser = null`.
