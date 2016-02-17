From: "desiderius" <desiderius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.falcon: removes dependencies
Date: Wed, 17 Feb 2016 15:29:39 +0000
Message-ID: <13068.c185255316@nixpkgs.nixlore.dev>
In-Reply-To: <13068@nixpkgs.nixlore.dev>
References: <13068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13068#issuecomment-185255316
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, It's a long time since my last work with NixOS and I got confused. For this package the unit tests were originally disabled because they runs locally but failed the CI. The following:

``` python
server = make_server('localhost', 9803, application)
server.serve_forever()
```

https://github.com/falconry/falcon/blob/0.3/tests/test_wsgi.py

fails in Travis with a `SError: [Errno 98] Address already in use` error.

About the circular dependency, It was between `testtools 2.0` and `fixtures`, but you can forget about that because this comment is related to one of my local branch which has the newer `testtools` (and don't work).

:bow: sorry for taking your time.
