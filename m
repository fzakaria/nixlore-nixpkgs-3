From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Thu, 09 Aug 2018 12:10:39 +0000
Message-ID: <40399.c411735733@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-411735733
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl @coretemp I have started fixing the things I pointed out above in my branch [feat/datadog-agent-v6](https://github.com/tazjin/nixpkgs/tree/feat/datadog-agent-v6). Ideally @rvl could cherry-pick these changes from my branch.

Changes so far (updating this continously):

* [Refactored the check configuration](https://github.com/tazjin/nixpkgs/commit/131accb37f102fa187b282b5def804d639bf8adf) to let users provide configuration for arbitrary checks
* [Refactored the core-integrations build process](https://github.com/tazjin/nixpkgs/commit/c9d00ea7cc512610a3ca6edf8d0b841897c53e88) to make it easier to include additional core integrations. It is also possible to supply completely custom integrations using this setup, but I'm not entirely sure *where* I should document that ...?
* [Added configuration option](https://github.com/tazjin/nixpkgs/commit/f0a825348dca4f13ad47a0e93068a305e2c74c0d) for the extra integrations to the `datadog-agent` module

All changes are tested on some NixOS 18.03 servers.
