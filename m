From: "linquize" <linquize@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a function "fetchdir"
Date: Thu, 15 May 2014 13:18:13 +0000
Message-ID: <2600.c43207637@nixpkgs.nixlore.dev>
In-Reply-To: <2600@nixpkgs.nixlore.dev>
References: <2600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2600#issuecomment-43207637
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried
```
src = fetchurl {
    url = `/home/demo/libxxx`;
};
```
It shows an error
    curl: (3) <url> malformed`

I also tried
```
src = fetchurl {
    url = `/home/demo/libxxx/`;
};

error: illegal name: `.drv'
```
so `fetchurl` does not work
