From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_whois_doesn=E2=80=99t_work?=
Date: Thu, 22 Feb 2024 15:14:31 +0000
Message-ID: <28787.c1959661714@nixpkgs.nixlore.dev>
In-Reply-To: <28787@nixpkgs.nixlore.dev>
References: <28787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28787#issuecomment-1959661714
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, I figured it out, it's the most stupid issue. At some point I edited /etc/services and changed the entry "nicname 43/tcp" into "whois 43/tcp", because the official IANA names don't make any sense to me.

It turns out `whois` tries to open a socket by passing the string value "nicname" as a port number, so it would fail.
