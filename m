From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: findutils tests fails
Date: Mon, 24 Feb 2020 16:15:11 +0000
Message-ID: <80352.c590410647@nixpkgs.nixlore.dev>
In-Reply-To: <80352@nixpkgs.nixlore.dev>
References: <80352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80352#issuecomment-590410647
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@truls,
Thank you for getting this started. I think we could have made an argument that the test in question tests a very specific property of the getdtablesize() function rather than dup2() and then make a case for former to be non-essential for findutils. But there is that fact that the test comes as a part of the established gnulib testsuite and maintainers might be reluctant to tailor the tests for their specific application. So this doesn't appear to be the path of the least resistance.

I've submitted a PR with your proposed solution. It should fix the issue for findutils and elsewhere.
