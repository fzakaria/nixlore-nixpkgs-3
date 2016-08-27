From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] isso: module & init at 0.9.10 WIP
Date: Sat, 27 Aug 2016 19:52:16 +0000
Message-ID: <13587.c242937329@nixpkgs.nixlore.dev>
In-Reply-To: <13587@nixpkgs.nixlore.dev>
References: <13587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13587#issuecomment-242937329
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `general.dbpath` don't get added into the config, the database don't get created, all comments are lost after restarting the service
- import created `/tmp/isso.db` but the service don't loads it
- `general.notify` also don't land in the config
- the current version of Isso is `0.10.4`, this is `0.9.10`
- there is a newline after each config line:

```
[general]
host = davidak.binary.lan.davidak.de
 davidak.de


[guard]
direct-reply = 3

enabled = true

ratelimit = 2

reply-to-self = false


```
