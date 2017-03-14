From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=C2=ABNightly_52.0=C2=BB_as_provided_by_the_`firefox`_packa?= =?utf-8?q?ge_crashes_on_master?=
Date: Tue, 14 Mar 2017 04:26:06 +0000
Message-ID: <23857.c286318867@nixpkgs.nixlore.dev>
In-Reply-To: <23857@nixpkgs.nixlore.dev>
References: <23857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23857#issuecomment-286318867
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the bisect again using 32bcda741a9f58d376ad1f1de0b051571cddc3d2 to fix the broken commits.  It just ended up with the 52 upgrade (a24aaae60252b8c383bdf480858c724c4b38c3b6) as the first bad commit.  Reverting the latter doesn't seem to help, so it could be some bad interaction between the two?

Edit: If I revert both of those commits on latest master it works.  I guess something must be wrong with one of the packages in 32bcda741a9f58d376ad1f1de0b051571cddc3d2.  I'll try to narrow it down tomorrow, unless someone beats me to it.
