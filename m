From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub installer: remove old kernels before copying new ones.
Date: Sun, 28 May 2017 09:48:20 +0000
Message-ID: <26165.c304503742@nixpkgs.nixlore.dev>
In-Reply-To: <26165@nixpkgs.nixlore.dev>
References: <26165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26165#issuecomment-304503742
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. They indeed can but because they are not linked by any profile there is no guarantee those configurations weren't garbage collected. I think we can assume they were -- it's not safe to rely on them;
2. Same logic -- if the profile wasn't still garbage collected (i.e. if you just did a `switch` or `boot`) it won't be removed, and if it was all bets are off. Anyway I don't think you can end up in a situation when you don't have any kernel because boot profile won't be collected until before a reboot [citation needed].
