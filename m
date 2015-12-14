From: "tdimiduk" <tdimiduk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa_drivers: build with older LLVM 3.6
Date: Mon, 14 Dec 2015 22:08:31 +0000
Message-ID: <11367.c164575356@nixpkgs.nixlore.dev>
In-Reply-To: <11367@nixpkgs.nixlore.dev>
References: <11367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11367#issuecomment-164575356
X-GitHub-Login: tdimiduk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this affected me as well, or at least the override @osener  referenced also fixed my X failure. I think the relevant lines from my log (journalctl) are: 
Dec 14 15:25:18 aerie display-manager-start[519]: : CommandLine Error: Option 'no-x86-call-frame-opt' registered more than once!
Dec 14 15:25:18 aerie display-manager-start[519]: LLVM ERROR: inconsistency in registered CommandLine options

Since I can boot with the override, it is not a big deal, but let me know if there is anything I can help with testing to fix this more properly. I have an HD5750
