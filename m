From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make symlinks that refer to the same output relative
Date: Tue, 26 Nov 2019 19:15:19 +0000
Message-ID: <74253.c558777636@nixpkgs.nixlore.dev>
In-Reply-To: <74253@nixpkgs.nixlore.dev>
References: <74253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74253#issuecomment-558777636
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Please note that I am only checking for references into the same output. So in general those shouldn't be the problem. You can still create arbitrary symlinks to directories that do not exist as long as they do not point into the output. Would that work for you?

Ah, right, same-output symlinks stay broken or valid after installation, and the situation where existence of a broken symlink to a nonexistent location is preferrable to plain absence of a directory entry sounds like a small component part of an unspeakable horror.
