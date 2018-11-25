From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Sun, 25 Nov 2018 00:38:54 +0000
Message-ID: <50900.c441406419@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-441406419
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My plan for `libcondordrmaa` was to provide a "`setupHook`" that would set `DRMAA_LIBRARY_PATH` environment variable. That should provide a matching functionality without need to patch `pythonPackages.drmaa`.

> I don't think that we want to have packages that are not functional by default.

Unfortunately simply nailing `pythonPackages.drmaa` to `libcondordrmaa` will not achieve this. The iceberg goes a bit further down to packaging HTCondor itself. Also, most people don't run their own batch systems, they use systems run by others (universities, government, private companies). Those systems usually run without any help of NixOS, so the purity of the environment will have some natural boundaries.
