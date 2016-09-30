From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fava: init at 1.0
Date: Fri, 30 Sep 2016 15:03:17 +0000
Message-ID: <15785.c250768115@nixpkgs.nixlore.dev>
In-Reply-To: <15785@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785#issuecomment-250768115
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it builds now. @Mic92 could you help me with the following issue: fava does not yet find the static stuff, like CSS and JS which are required to run the website properly.

To reproduce my issue:
``` bash
cat <<EOS > example.beancount
2016-01-01 open Assets:Cash
EOS
nix-build -A fava
./result/bin/fava ./example.beancount
```
And then go to `localhost:5000` - see the output of fava, it yields 404 for all static things and so on ... I don't know how to properly solve this issue.
