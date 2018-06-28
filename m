From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.17.1 -> 2.18.0, round 2
Date: Thu, 28 Jun 2018 12:27:30 +0000
Message-ID: <42575.c401017304@nixpkgs.nixlore.dev>
In-Reply-To: <42575@nixpkgs.nixlore.dev>
References: <42575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42575#issuecomment-401017304
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What was causing the failures with the last major bump causing it to be reverted 3 times? Is it a reasonable risk here as well? Is it perhaps an idea to test it by building a smaller job?

Good question--after that silliness we (well, @layus mostly, IIRC) fixed and started always running git's (installCheck) tests to ensure things at least mostly work as expected.

These tests would have caught the problem we encountered last time, re:https://github.com/NixOS/nixpkgs/pull/38387.

Things were made worse by updates being merged separately (perhaps separate PR's? I don't recall) onto both master and staging, and we kept reverting as the two were merged into each other :(.

The update to 2.18.0 was reverted once already, but not due to general usage failure in the package itself but because our fetchgit apparently relied on behavior upstream changed-- but so IMO this is different since git was working "as intended".  Since breakage resulting from git working as expected seems unlikely, I'd say staging is appropriate but if folks disagree I certainly won't stand in the way of performing additional testing first.
