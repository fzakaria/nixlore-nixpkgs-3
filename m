From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Refactor another ~100 package from python-packages.nix -> python-modules
Date: Wed, 24 Oct 2018 16:53:29 +0000
Message-ID: <48633.c432739246@nixpkgs.nixlore.dev>
In-Reply-To: <48633@nixpkgs.nixlore.dev>
References: <48633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48633#issuecomment-432739246
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@costrouc As long as the fetcher is written in some way that it gets modified by changing the version string somewhere in the file, and the hash for it is somewhere in the file, and `nix-prefetch-url` works,  it should work. So, all the main fetchers work, but sometimes expressions are formatted in a way that doesn't works, for example, the `rev` might not be based on the version, or `fetchgit` is using the commit sha.

As for what to do for python things, I want to defer to @FRidh. I'm not familiar with the Python ecosystem.
