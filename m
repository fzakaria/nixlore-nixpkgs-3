From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Tue, 13 Mar 2018 07:34:56 +0000
Message-ID: <36842.c372572999@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-372572999
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch I don't normally watch video, but yes, I have read your slides before.

In a way, this PR is orthogonal in a way: you want a way to run tests, I want a way to create them. You were willing to agree with VM tests, I want to avoid their overhead in a hope that faster tests are easier to debug and run, so there will be more of them. Imagine an auto-upgrade script that will be able claim «In 2017, half of the upgrades got strictly less testing — manual testing — than the amount we run automatically».

I am not sure I completely believe in full feasibility of your maxim re: locality and unavoidability of tests, because I want to have tests like TeXLive + Zathura that cannot be ascribed to any single package, and an interoperability test is hard to assign to any one side (and in some other cases can also increase build closure beyond reason, even if Zathura happens to depend on TeXLive in this specific case).
