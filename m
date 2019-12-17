From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] blast: init at 2.10.0
Date: Tue, 17 Dec 2019 14:49:05 +0000
Message-ID: <61430.c566573442@nixpkgs.nixlore.dev>
In-Reply-To: <61430@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430#issuecomment-566573442
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have successfully built it locally. The tests are not being run
```
running tests
no check/test target in Makefile, doing nothing
```
Since you remove the unit tests at `postInstall` due to the lack of external databases, are you sure that`doCheck = true` is any useful? (BTW, `boost` seems to be only needed for tests)
