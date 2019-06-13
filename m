From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 11.10.4 -> 11.10.5
Date: Thu, 13 Jun 2019 00:12:51 +0000
Message-ID: <63045.c501500237@nixpkgs.nixlore.dev>
In-Reply-To: <63045@nixpkgs.nixlore.dev>
References: <63045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63045#issuecomment-501500237
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the fix list there's a bug that appears to be an unauthed RCE, so merging this until @flokli reviews Merges are bf01a3ba948eaad0994ef73695defd15dcca05fc (technically done with a cherry-pick) and backport 57132325b51897cca29065baf4779351fefcb3e1

@mmahut Actually, this PR should have been opened against `master`, and a backport generated with `git cherry-pick -x` sent to `release-19.03`. Sorry for having misunderstood your question on IRC!

Also, I think the test is broken (and already was before this PR), as I'm unable to run it on my computer, but let's try to run it on ofborg anyway -- cc @fpletz @globin @krav as maintainers, and @flokli who apparently was expected for review.

@GrahamcOfBorg build nixosTests.gitlab
