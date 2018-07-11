From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 8.2 -> 8.3
Date: Wed, 11 Jul 2018 21:54:23 +0000
Message-ID: <43281.c404322910@nixpkgs.nixlore.dev>
In-Reply-To: <43281@nixpkgs.nixlore.dev>
References: <43281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43281#issuecomment-404322910
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, checking that a minor package update doesn't break any reverse dependencies.

Ah right. But that shouldn't stop us from improving our current workflow.

By the way in relevant sage related news: There is [work upstream](https://trac.sagemath.org/ticket/25270) to make it possible to run tests in limited time. That would make it possible to test most of sage in a fraction of the time. I was thinking about completely splitting the tests from the main package anyways (while still making them a dependency). So then there could be `sage.tests` (which would be a dependency of the sage package) and `sage.quicktests` which would run maybe 10 minutes and could be used for reverse-dependency checks.
