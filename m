From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Don't kill kthreads during bootup
Date: Fri, 06 May 2016 17:31:54 +0000
Message-ID: <15275.c217508055@nixpkgs.nixlore.dev>
In-Reply-To: <15275@nixpkgs.nixlore.dev>
References: <15275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15275#issuecomment-217508055
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, you say "killing kthreads", but it's not that they die and disappear. As for the RAID thread case, it's about signaling them.

At some point in history, RAIDs had to be deactivated before poweroff to be properly later activated, but as people started to use rootfs, it was not always possible to deactivate the array, and they thought of the slow safe mode. As most shutdown sequences do a killall, that would hit the kthreads of raid that would put the RAIDs in safemode not requiring the deactivation.
