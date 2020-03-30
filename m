From: "mbarak" <mbarak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package ruby-debug-ide
Date: Mon, 30 Mar 2020 15:25:57 +0000
Message-ID: <83779.c606068092@nixpkgs.nixlore.dev>
In-Reply-To: <83779@nixpkgs.nixlore.dev>
References: <83779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83779#issuecomment-606068092
X-GitHub-Login: mbarak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try patching the dependency tree manually to see if it fixes the error.

I tried using a local version of `ruby-debug-ide` where I explicitely set `debase` as a dependency in the `Gemfile`. That didn't work.
Do you have anything else I could try?

Also, it seems like `ruby-debug-ide` tries to install its dependency twice: once with a `Gemfile` and once in `mkrb_conf.rb` here:
https://github.com/ruby-debug/ruby-debug-ide/blob/master/ext/mkrf_conf.rb#L31

This might be part of the issue.
