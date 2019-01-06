From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchutils: various fixes
Date: Sun, 06 Jan 2019 10:50:57 +0000
Message-ID: <53449.c451732137@nixpkgs.nixlore.dev>
In-Reply-To: <53449@nixpkgs.nixlore.dev>
References: <53449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53449#issuecomment-451732137
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the offending comment: https://github.com/twaugh/patchutils/commit/14261ad5461e6c4b3ffc2f87131601ff79e2a0fc

It fixes the header detecton and makes sure extended git headers are not dropped as they were before (apparently by accident). I got it wrong in my previous comment: the new patch does *not* miss those lines, while the previous ones did.

Not sure what to do here. Revert the commit? Never upgrade patchutils? Adjust all hashes in nixpkgs somehow?
