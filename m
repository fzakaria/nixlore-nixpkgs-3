From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.dm-sonnet: fix build
Date: Wed, 26 Jun 2019 11:28:35 +0000
Message-ID: <63806.c505835136@nixpkgs.nixlore.dev>
In-Reply-To: <63806@nixpkgs.nixlore.dev>
References: <63806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63806#issuecomment-505835136
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, my fault. Did a wrong hard reset.

Do you have any idea why pip may fail to find a dependency even though its in `propagatedBuildInputs`? The dm-sonnet 1.33 build complains about a missing `tensorflow-probability`, apparently it didn't find any version:

```
Collecting tensorflow-probability>=0.6.0 (from dm-sonnet==1.33)
  ERROR: Could not find a version that satisfies the requirement tensorflow-probability>=0.6.0 (from dm-sonnet==1.33) (from versions: none)
ERROR: No matching distribution found for tensorflow-probability>=0.6.0 (from dm-sonnet==1.33)
```
