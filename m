From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Fri, 07 Apr 2017 18:17:52 +0000
Message-ID: <24563.c292612899@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-292612899
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 I think I finished:

```
# good: [a368a80c90f1a0ccffb59017e1900e87b9c66824] libxkbcommon: add ttuegel to maintainers
git bisect good a368a80c90f1a0ccffb59017e1900e87b9c66824
# skip: [8ec7f51167b2c23b951509a6ab6b077a9c2778cf] phonon: 4.9.0 -> 4.9.1
git bisect skip 8ec7f51167b2c23b951509a6ab6b077a9c2778cf
# bad: [c93c57b8acb59b0904bee2a4208c25e245f50972] plasma5: 5.8.6 -> 5.9.3
git bisect bad c93c57b8acb59b0904bee2a4208c25e245f50972
# skip: [cd7d8a60b44a80bab95b1cfceb58b27443bce502] qt58: init at 5.8.0
git bisect skip cd7d8a60b44a80bab95b1cfceb58b27443bce502
# only skipped commits left to test
# possible first bad commit: [c93c57b8acb59b0904bee2a4208c25e245f50972] plasma5: 5.8.6 -> 5.9.3                                      
# possible first bad commit: [8ec7f51167b2c23b951509a6ab6b077a9c2778cf] phonon: 4.9.0 -> 4.9.1                                       
# possible first bad commit: [cd7d8a60b44a80bab95b1cfceb58b27443bce502] qt58: init at 5.8.0
```

Can you duplicate my results ?
