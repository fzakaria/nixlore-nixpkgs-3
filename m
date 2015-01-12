From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkOverridable: Use functors to allow overridable functions
Date: Mon, 12 Jan 2015 13:24:42 +0000
Message-ID: <5672.c69568668@nixpkgs.nixlore.dev>
In-Reply-To: <5672@nixpkgs.nixlore.dev>
References: <5672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5672#issuecomment-69568668
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is always an alternative to `override`, namely, call the original function with the right arguments. For instance,

```
foo = function { x = true; };
bar = foo.override { x = false; };
```

is equivalent to

```
bar = function { x = false; };
```
