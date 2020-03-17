From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmidiarp: init at 0.6.5
Date: Tue, 17 Mar 2020 23:00:00 +0000
Message-ID: <82795.c600341106@nixpkgs.nixlore.dev>
In-Reply-To: <82795@nixpkgs.nixlore.dev>
References: <82795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82795#issuecomment-600341106
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice. I need to remember that!

You can also just put in an invalid sha (I usually just change the last character to a). 

This may seem like a hack (it is), but some fetch helpers such as `fetchpatch` will do some processing on the contents and change the contents before determining the sha, and if you do a `nix-prefetch`, you'll get cached hits (the sha before fetchpatch does its processing).
