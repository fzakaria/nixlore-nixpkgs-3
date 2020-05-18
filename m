From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.rtl8821ce can't be compiled
Date: Mon, 18 May 2020 21:47:19 +0000
Message-ID: <88068.c630452305@nixpkgs.nixlore.dev>
In-Reply-To: <88068@nixpkgs.nixlore.dev>
References: <88068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88068#issuecomment-630452305
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is [rather behind](https://github.com/tomaspinho/rtl8821ce/compare/ab6154e150bbc7d12b0525d4cc1298ae196e45de...master) the upstream GitHub repository it tracks which is the cause of this breakage. Bumping it to master should suffice in resolving this.

Specifically, [this](https://github.com/tomaspinho/rtl8821ce/commit/48c223a03ce82644d58fe410e755806fa6c1e461) commit is the one that fixes the failure I too observed in rtl8821ce today while setting up NixOS.
