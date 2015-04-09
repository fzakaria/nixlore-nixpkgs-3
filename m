From: "giogadi" <giogadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Force cmake to only search for packages in buildInputs
Date: Thu, 09 Apr 2015 14:54:22 +0000
Message-ID: <7141.c91254427@nixpkgs.nixlore.dev>
In-Reply-To: <7141@nixpkgs.nixlore.dev>
References: <7141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7141#issuecomment-91254427
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Oh man, those KDE packages are complex. After seeing those, I'm not at all surprised that this PR could break that.

Unfortunately this might mean that the approach in this PR is not the way to go; I'll look into alternatives. Since the goal is for cmake to avoid looking at system libraries, I'll look into explicitly patching out any references to system libraries within cmake's source.
