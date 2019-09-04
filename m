From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.weechat-otr: init at 1.9.2
Date: Wed, 04 Sep 2019 07:34:40 +0000
Message-ID: <62743.c527781041@nixpkgs.nixlore.dev>
In-Reply-To: <62743@nixpkgs.nixlore.dev>
References: <62743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62743#issuecomment-527781041
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright, tested with the checkout PR and this beauty here:
`nix-shell -p '(weechat.override { configure = {...}: { scripts = [ weechatScripts.weechat-otr ]; };})'`
seems to work, since weechat shows this at startup:
`registered script "otr", version 1.9.2 (Off-the-Record messaging for IRC)`

can we build this with python3? python2 is gonna be EOL quite soon
