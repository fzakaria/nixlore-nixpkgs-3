From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS (postfix) places mail in /var/spool/mail but $MAIL points to /var/mail/*
Date: Tue, 14 Apr 2015 12:20:39 +0000
Message-ID: <7336.c92788989@nixpkgs.nixlore.dev>
In-Reply-To: <7336@nixpkgs.nixlore.dev>
References: <7336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7336#issuecomment-92788989
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What? You don't have $MAIL environment variable at all?

```
$ echo $MAIL
/var/mail/bfo
```

AFAICS, it is bash that has the compiled in $MAIL pointing to /var/mail/*.

After thinking about this for a bit, I guess the /var/mail -> /var/spool/mail symlink is the best option. Then we are the most compatible and don't have to rebuild anything.
