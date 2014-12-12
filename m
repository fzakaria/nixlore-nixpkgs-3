From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] updated dmtcp major versions
Date: Fri, 12 Dec 2014 08:19:59 +0000
Message-ID: <5229.c66743827@nixpkgs.nixlore.dev>
In-Reply-To: <5229@nixpkgs.nixlore.dev>
References: <5229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5229#issuecomment-66743827
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the build needs `$USER` to be defined, then you can do that in the `preConfigure` hook, i.e. by adding the attribute

```
preConfigure = "export USER=nobody";
```

to the expression. Generally speaking, builds should not depend on the name of the user that's running them, IMHO, and I have time imagining what valid use case that script could have for such a check. It might be worthwhile to bring this topic up to the authors.
