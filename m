From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Rework grsecurity support
Date: Fri, 02 Sep 2016 21:03:52 +0000
Message-ID: <16107.c244486896@nixpkgs.nixlore.dev>
In-Reply-To: <16107@nixpkgs.nixlore.dev>
References: <16107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16107#issuecomment-244486896
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@8573 thanks for testing, feedback like this is crucial for getting grsec support into decent shape.

spl is broken on vanilla linux 4.7 as well, so I'm not sure if the build error is directly related to grsec. Probably needs revisiting once it builds against 4.7. 

My primary concern has been to lower the bar for using grsec, so I've probably been overly conservative in some cases wrt. disabling potentially problematic features/modules. A problem that manifests as a build error is fairly benign IMO, the more insidiuous ones cause problems at runtime (which was the problem with zfs, originally, iirc). In those cases I've generally opted to disable features just to be sure. With more testing, I hope this situation improves.
