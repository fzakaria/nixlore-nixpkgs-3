From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: add relocatable executable support
Date: Sat, 14 Nov 2026 16:10:28 +0000
Message-ID: <587965.c6880390118@nixpkgs.nixlore.dev>
In-Reply-To: <587965@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965#issuecomment-6880390118
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114161028._DWNttZbjj8oH8HDgyQXINWC8TQxqmU-H4t6O82xb2k@z>

> I strongly dislike this. Just rewriting all the dynamic loader paths does not actually make anything relocatable, and given you still need root to set up the binfmt handler in the first place, enabling userns gets you much of the same results with significantly less complexity.

It's the load bearing part though we need to start the work. So something has to start.

I can understand your dislike and preference, and that's why the whole module system is supported to allow enable and disable.  
Similar to traditional binfmt which we currently support, you can also achieve the same a multitude of ways without root and yet the binfmt option exists, 🫠

🙇
