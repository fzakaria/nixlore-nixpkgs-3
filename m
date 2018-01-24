From: "uwap" <uwap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postfix: fix default postfix config
Date: Wed, 24 Jan 2018 22:12:08 +0000
Message-ID: <34060.c360291198@nixpkgs.nixlore.dev>
In-Reply-To: <34060@nixpkgs.nixlore.dev>
References: <34060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34060#issuecomment-360291198
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With your PR I think it is impossible to remove default configs.

For example the default postfix config for recipient_canonical_maps is
```
recipient_canonical_maps = [ "tcp:127.0.0.1:10002" ]
```
If I want to set it to `[ "tcp:127.0.0.1:10003" ]` **instead**, I would write
```
recipient_canonical_maps = [ "tcp:127.0.0.1:10003" ]
```
which would now merge to
```
recipient_canonical_maps = [ "tcp:127.0.0.1:10002" "tcp:127.0.0.1:10003" ]
```
