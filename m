From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oracle-instantclient: 23.26.3.0.0 -> 23.26.4.0.0
Date: Wed, 30 Dec 2026 15:42:18 +0000
Message-ID: <580793.r6562661400@nixpkgs.nixlore.dev>
In-Reply-To: <580793@nixpkgs.nixlore.dev>
References: <580793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580793#pullrequestreview-6562661400
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked against Oracle's download pages today. 23.26.4.0.0 is the only 23.x release listed for Linux x86-64 and ARM64 now (23.26.3 is gone from the page, though the `2326300` URLs still answer 200). All ten SRI hashes in `sources.json` decode to the SHA256 sums Oracle publishes for the basic, sdk, sqlplus, tools and odbc zips on both architectures. The diff is the version, directory and hashes only; `aarch64-darwin` stays at 23.26.2.0.0 as before, since the update script covers Linux only.

On the `nixpkgs-review` result above: `oracle-instantclient` and the PHP and Perl dependents built on both Linux targets. The two `cx-oracle` failures are `ModuleNotFoundError: No module named 'pkg_resources'` inside cx-oracle 8.3.0's own setuptools build, which does not involve the instant client (same as #332998).

I have not built this PR myself.
