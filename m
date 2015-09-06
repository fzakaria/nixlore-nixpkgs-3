From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: find -perm /mode doesn't work on Darwin
Date: Sun, 06 Sep 2015 02:18:11 +0000
Message-ID: <9044.c138027979@nixpkgs.nixlore.dev>
In-Reply-To: <9044@nixpkgs.nixlore.dev>
References: <9044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9044#issuecomment-138027979
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about using `-0100` instead of `/0100` or `+0100`?
`-` finds files with "All of the permission bits mode are set for the file" while `/` finds "Any of the permission bits mode are set for the file". Since we specify only one bit, it makes no difference.
Both BSD find and busybox support `-0100` syntax.
