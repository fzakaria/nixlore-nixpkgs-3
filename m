From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snakemake: 5.13.0 -> 5.15.0
Date: Fri, 24 Apr 2020 19:01:13 +0000
Message-ID: <85913.c619189093@nixpkgs.nixlore.dev>
In-Reply-To: <85913@nixpkgs.nixlore.dev>
References: <85913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85913#issuecomment-619189093
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/snakemake/snakemake/blob/master/CHANGELOG.rst

[5.15.0] - 2020-04-21
=====================
Changed
-------
- The resource directive can now take strings, e.g. for defining a GPU model (see docs). This will e.g. be used for upcoming updates to cloud executors.
- More extensive conda cleanup with --conda-cleanup-packages, meant for CI usage.
- Further polish for reports.

[5.14.0] - 2020-04-08
=====================
Changed
-------
- Redesigned HTML reports, with improved interface and performance.
- For big data, HTML reports can now be stored as ZIP, where files are not anymore embedded but rather are stored in an auxilliary folder, such that they don't have to be in memory during report rendering.
- Added subcategories to report (see docs).
- Fixed a bug linter, leading to only one rule or snakefile to be linted.
- Breaking change in CLI: added flags --conda-cleanup-envs and --conda-cleanup-pkgs, removed flag --cleanup-conda.
- Fixed scheduling of pipe jobs, they are now always scheduled, fixing a hangup.
- Corrected quoting of shell command for cluster submission.
