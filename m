From: "cevheri" <cevheri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libredb-studio: init at 2.3.0
Date: Sat, 19 Dec 2026 14:06:57 +0000
Message-ID: <603774.c7868489252@nixpkgs.nixlore.dev>
In-Reply-To: <603774@nixpkgs.nixlore.dev>
References: <603774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603774#issuecomment-7868489252
X-GitHub-Login: cevheri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219140657.jDYGR6--Xj_Z-zDQlO9JQf13-4GbniiY22heiMrTnNI@z>

2.4.0 is out, could you bump the PR to it before merge? Running `update.py` should only change `sources.json`: the launcher is identical between 2.3.0 and 2.4.0, so the three `--replace-fail` patterns still match. For context, the Node.js fix in 2.4.0 does not affect this package since it runs on `nodejs_24`; the bump is just so the package starts at the current release. I will re-approve after the update.

To be clear, the bump is not a blocker: if a committer is ready to merge at 2.3.0, that is fine, and the update script can take it to 2.4.0 afterwards.
