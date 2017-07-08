From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Sat, 08 Jul 2017 10:49:45 +0000
Message-ID: <27105.c313848736@nixpkgs.nixlore.dev>
In-Reply-To: <27105@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#issuecomment-313848736
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm if I understood you correctly, resulting file will be:
```
127.0.0.1 foo.bar.baz
127.0.0.1 a.b.c
127.0.0.1 localhost
```
This will [break many things](https://lists.debian.org/debian-devel/2004/06/msg00468.html).

My aim is to have the file:
```
127.0.0.1 foo.bar.baz a.b.c localhost
```
