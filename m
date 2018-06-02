From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP fwupd: 1.0.5 -> 1.1.0
Date: Sat, 02 Jun 2018 15:59:34 +0000
Message-ID: <39792.c394097348@nixpkgs.nixlore.dev>
In-Reply-To: <39792@nixpkgs.nixlore.dev>
References: <39792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39792#issuecomment-394097348
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides the test issue the PR seems to be working and could be merged IMHO.

**Edit:** I forgot about the rights issue in issue #39386. In short I need to mount the /boot partition with fmask=0002,dmask=0002, i.e. the group needs write access. As this already likely an issue older fwupd version, I rather create a new PR than block this one, as this needs further investigating. I'm not even sure if the permission changes reliably fixes the issue.
