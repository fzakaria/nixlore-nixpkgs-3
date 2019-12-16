From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: Leftover tasks towards unified Python integration tests
Date: Mon, 16 Dec 2019 13:31:01 +0000
Message-ID: <72828.c566061823@nixpkgs.nixlore.dev>
In-Reply-To: <72828@nixpkgs.nixlore.dev>
References: <72828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72828#issuecomment-566061823
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I'm assuming it was a compromise in compute resources vs validity guarantees. 

Initial version was run on weakly managed and non-exclusive-use infrastructure without a way to filter by features… So an alive human was expected to stand behind each build (and there are still timeouts)

Note that a change that touches gtk can force a chromium rebuild if you ask for all tests, which will timeout after consuming a lot of build resources. So the proposed rules sometimes tries to build more than the current deployment finds acceptable.

>There may be some history in there as well, as nixos modules used to be a separate repo altogether

I think Nixpkgs-NixOS re-merge is older than ofBorg
