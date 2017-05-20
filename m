From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix typo in manual about options without defaults
Date: Sat, 20 May 2017 13:47:14 +0000
Message-ID: <25934.c302874246@nixpkgs.nixlore.dev>
In-Reply-To: <25934@nixpkgs.nixlore.dev>
References: <25934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25934#issuecomment-302874246
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I've just built an example of what error message nix produces when this happens:

```
error: The option `bla' is used but not defined.
```

I've also tested what happens when you declare an option without `default`, but don't set (define) it and don't use (evaluate) it anywhere: In that case, it runs through without complaining.

Should I change the wording to e.g.

```
value is used (evaluated) anywhere, an error will be thrown.
```

?
