From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abiword: 3.0.1 -> 3.0.2
Date: Fri, 03 Nov 2017 19:03:39 +0000
Message-ID: <31194.c341797973@nixpkgs.nixlore.dev>
In-Reply-To: <31194@nixpkgs.nixlore.dev>
References: <31194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31194#issuecomment-341797973
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a conflict between:

```
    (fetchurl {
      url = https://bugzilla.abisource.com/attachment.cgi?id=5860;
      sha256 = "02p8kz02xm1197zcpzjs010mna9hxsbq5lwgxr8b7qhh9yxja7al";
    })
```

and

```
    (fetchurl {
      url = https://bugzilla.abisource.com/attachment.cgi?id=5837;
      sha256 = "15j4ysms56bb7zs01bqdin9n9jiax0k5q17r9915hvvx2x559wh5";
    })
```

It would be the best to use 5860 as is and place the modified smaller one to the repo.
