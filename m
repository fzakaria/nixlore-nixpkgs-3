From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura: 4.4.0 -> 4.5.0
Date: Tue, 10 Mar 2020 16:28:01 +0000
Message-ID: <82196.c597181846@nixpkgs.nixlore.dev>
In-Reply-To: <82196@nixpkgs.nixlore.dev>
References: <82196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82196#issuecomment-597181846
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's mostly because the nix-shell is loading shellhooks when I'm reviewing, which for python packages, puts them on the PYTHONPATH. And in this case, it's picking up packages for the wrong interpreter, and causing issues.

However, this is similar to how a user has their environment. So the packages could be leaking.
