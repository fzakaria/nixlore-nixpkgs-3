From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail to build scikit-learn. tests fail.
Date: Sun, 25 Feb 2018 09:24:33 +0000
Message-ID: <35436.c368295165@nixpkgs.nixlore.dev>
In-Reply-To: <35436@nixpkgs.nixlore.dev>
References: <35436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35436#issuecomment-368295165
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, glad to hear you're able to use the sklearn package now.

My mistake with an empty `checkPhase`. Overriding `checkPhase = "true";` would work however.

I had a closer look at the text of the test failure message. Firstly, it is a doctest not a normal test. Secondly, the only difference is whitespace. [Apparently][1], numpy have changed their array `__repr__` formatting in 1.14. And we have recently updated numpy in commit 9bb18f612a204cf0de161c04d9eb6756d92b54d6.

I think the best course of action would be to make a nixpkgs pull request disabling scikitlearn doctests unconditionally (i.e. not just darwin), like you have done. Then raise an issue with scikit-learn. Ideally we should run doctests. Maybe there is a better way of invoking the tests.

[1]: https://mail.python.org/pipermail/numpy-discussion/2017-June/076947.html
