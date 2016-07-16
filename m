From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 6.9.3-9 -> 6.9.5-2
Date: Sat, 16 Jul 2016 16:38:22 +0000
Message-ID: <16958.c233138883@nixpkgs.nixlore.dev>
In-Reply-To: <16958@nixpkgs.nixlore.dev>
References: <16958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16958#issuecomment-233138883
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then I'll suggest the same thing we discussed regarding librsvg (https://github.com/NixOS/nixpkgs/pull/16735): To follow upstream and use the imagemagick namespace as the current branch (http://imagemagick.org/) and the previous v6 branch as the legacy (http://legacy.imagemagick.org/) branch.

Either way, I've changed the title to WIP as well.

Regardless, 6.9.3-10 is too old. 6.9.5-2 is the one you want. Even without the CVE, there were security and bug fixes in-between:

http://legacy.imagemagick.org/script/changelog.php
```
2016-05-25 6.9.4-5 Cristy <quetzlzacatenango@image...>
Security improvements to TEXT coder broke it (reference

2016-05-03 6.9.3-10 Cristy <quetzlzacatenango@image...>
Sanitize input filename for http / https delegates (improved patch).
Fix for possible security vulnerabilities (reference https://www.imagemagick.org/discourse-server/viewtopic.php?f=4&t=29588).
```
From what I can tell, CVEs are just for disclosed vulnerabilities that are found in the wild. If the [change log](http://legacy.imagemagick.org/script/changelog.php) mentioned security fixes, then it's still a security fix... No?
