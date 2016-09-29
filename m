From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pypoppler: init at 0.12.2
Date: Thu, 29 Sep 2016 12:37:42 +0000
Message-ID: <19078.c250453846@nixpkgs.nixlore.dev>
In-Reply-To: <19078@nixpkgs.nixlore.dev>
References: <19078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19078#issuecomment-250453846
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build yet, since it cannot find a header 

```
poppler.override:23:26: fatal error: glib/poppler.h: No such file or directory
```

even though the header is at

```
${pkgs.poppler.dev}/include/poppler/glib/poppler.h
```

Setting `CFLAGS` didn't help either.
