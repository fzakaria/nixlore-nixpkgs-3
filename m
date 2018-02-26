From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-desktopitem: make genericName optional
Date: Mon, 26 Feb 2018 06:29:00 +0000
Message-ID: <26416.c368403143@nixpkgs.nixlore.dev>
In-Reply-To: <26416@nixpkgs.nixlore.dev>
References: <26416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26416#issuecomment-368403143
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any particular reason why we are creating the .desktop file under share/applications instead of just in the root of the derivation? The .desktop are always copied into place later as well as processed again later to fix up paths so there isn't much point in having to dig it out from a directory structure several directories deep.
