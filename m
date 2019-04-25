From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fortune: 1.99.1 -> 2.6.2
Date: Thu, 25 Apr 2019 08:23:35 +0000
Message-ID: <55171.c486569366@nixpkgs.nixlore.dev>
In-Reply-To: <55171@nixpkgs.nixlore.dev>
References: <55171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55171#issuecomment-486569366
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this change I can no longer specify a file:

```
$ fortune pratchett
No fortunes found
```

tracing shows that it only looks for the fortune file in the FORTDIR, not the LOCFORTDIR.
