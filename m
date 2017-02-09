From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: Setuid interface
Date: Thu, 09 Feb 2017 07:46:40 +0000
Message-ID: <22532.c278570026@nixpkgs.nixlore.dev>
In-Reply-To: <22532@nixpkgs.nixlore.dev>
References: <22532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22532#issuecomment-278570026
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say that sometimes having some package available in the system path makes sense both with and without setuid wrapper (for different use cases), so not having a system-level override at all would be a step back.

As for UID/GID management, maybe recommending the default names and allocating new ids if the names are unknown would be OK, but that requires state, because such a user name could be added to the global list of UIDs later…
