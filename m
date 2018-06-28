From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedgnuplot: init at 1.49
Date: Thu, 28 Jun 2018 10:56:53 +0000
Message-ID: <42668.c400996370@nixpkgs.nixlore.dev>
In-Reply-To: <42668@nixpkgs.nixlore.dev>
References: <42668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42668#issuecomment-400996370
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I disable tests even if they are skipped in upstream?

In this situation I would suggest to disable tests with a comment explaning why. This saves other people a little time to understand what's going on.

```
# tests require gnuplot 4.6.4 and are completely skipped with gnuplot 5
doCheck = false; 
```
