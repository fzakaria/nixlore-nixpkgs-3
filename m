From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.setuptools: Remove windows files and make reproducible
Date: Wed, 23 Oct 2019 09:21:51 +0000
Message-ID: <71101.c545352988@nixpkgs.nixlore.dev>
In-Reply-To: <71101@nixpkgs.nixlore.dev>
References: <71101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71101#issuecomment-545352988
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is indeed the cause of the regression. Thanks for bisecting! Note I did not push this commit, but pushed 90be4c2c7875c9487508d95b5c638d97e2903ada instead. It uses hooks instead of the phases defined here, however, it eventually runs the same commands.

The next question is, what part exactly is causing it. So, it is not the environment variable `SETUPTOOLS_INSTALL_WINDOWS_SPECIFIC_FILES` but it is the change from egg to wheel. When building as egg, the twisted build succeeds, when building `setuptools` as wheel, it does not.
