From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: nixos-help knows about colon-separated BROWSER
Date: Sun, 02 Sep 2018 18:30:20 +0000
Message-ID: <45911.c417949898@nixpkgs.nixlore.dev>
In-Reply-To: <45911@nixpkgs.nixlore.dev>
References: <45911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45911#issuecomment-417949898
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[grahamc@Morbo:~]$ BROWSER=foo:bar:baz:firefox:google-chromestable

[grahamc@Morbo:~]$      browser="$(
>         IFS=: ; for b in $BROWSER; do
>           [ -n "$(type -P "$b" || true)" ] && echo "$b" && break
>         done
>       )"

[grahamc@Morbo:~]$ echo $browser
firefox

```
