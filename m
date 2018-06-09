From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Sat, 09 Jun 2018 15:35:08 +0000
Message-ID: <36842.c395978179@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-395978179
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To pitch in: a short testing feedback loop is absolutely critical if you want to encourage a test-driven packaging process. Test durations should ideally be measured in seconds, and be short enough that they don't (mentally) interrupt whatever fixing work you're trying to do. It should be a matter of 'open terminal, run command, look at output, go back to fixing'.

The current bootstrapping time for any system test is simply too high to usefully test application functionality.

If we don't want deduplication, then perhaps we should look into possible ways to deduplicate the testing functionality between system tests and these proposed application integration tests; but that application integration tests are *necessary* as a third category is not really in question.

(EDIT:  To be clear, I'm *not* saying that the system tests are not useful. But "test that everything works in the context of a NixOS system" and "test that particular functionality works when combined with particular other applications" are two distinctly different usecases, with different optimal tradeoffs.)
