From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.scrapy is broken
Date: Mon, 17 Dec 2018 19:39:43 +0000
Message-ID: <52229.c447972020@nixpkgs.nixlore.dev>
In-Reply-To: <52229@nixpkgs.nixlore.dev>
References: <52229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52229#issuecomment-447972020
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have paid more attention: it is actually `python3Packages.testfixtures` fails to build (scrapy fails because of a dependency failure).

I am not sure this is python 3.7 issue, as the bisected patch only updates pytest. (I have also tried applying https://github.com/Simplistix/testfixtures/pull/88 —that didn't help.)
