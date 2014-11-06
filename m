From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setup.hi: openBinaryFile: permission denied
Date: Thu, 06 Nov 2014 13:32:44 +0000
Message-ID: <4851.c61978713@nixpkgs.nixlore.dev>
In-Reply-To: <4851@nixpkgs.nixlore.dev>
References: <4851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4851#issuecomment-61978713
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue should be fixed by 53eee14. Can you please cherry-pick that commit and try whether it works for you?

Unfortunately, this change triggers a complete rebuild of all Haskell packages. You can get binary packages from http://hydra.cryp.to/project/nixpkgs, though; it's building right now.

If you can confirm that this patch fixes the issue, I'll merge to `master`.
