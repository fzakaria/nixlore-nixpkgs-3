From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow overriding SSL library in Erlang
Date: Mon, 22 Jul 2019 09:34:36 +0000
Message-ID: <65233.c513717449@nixpkgs.nixlore.dev>
In-Reply-To: <65233@nixpkgs.nixlore.dev>
References: <65233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65233#issuecomment-513717449
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I mean is:
Keep it as is, just modify the second line like:
```diff
- , libxml2, libxslt, ncurses, openssl, perl, autoconf
+ , libxml2, libxslt, ncurses, openssl ? null, perl, autoconf
```

Because if you override `ssl` to use a different package than `openssl` you don't need to pass `openssl` to the wrapping function.
