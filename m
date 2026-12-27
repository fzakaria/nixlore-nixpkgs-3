From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiorpcx: fix build
Date: Sun, 27 Dec 2026 15:00:36 +0000
Message-ID: <608067.r6521998752@nixpkgs.nixlore.dev>
In-Reply-To: <608067@nixpkgs.nixlore.dev>
References: <608067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608067#pullrequestreview-6521998752
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227150036.RQStvoPeDYKqMY9W0ipUQYJ8A4K9Pjv8htwtuCrB0Zw@z>

Approved.

I think I've found a better fix. Now it's ready for the review. Nixpkgs moved to pytest 9.2, and pytest-asyncio v0.26 doesn't work with that.

The patch now applies the whole upstream commit [`b8ce3288`](https://github.com/kyuupichan/aiorpcX/commit/b8ce32889c45c98b44c4e247ec0b0ae206e9ee91) "Remove event_loop fixture usage from tests".

Reviewed-by: seberm <seberm@users.noreply.github.com>
