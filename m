From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Made fetchgit with leaveDotGit deterministic
Date: Mon, 04 Aug 2014 20:20:52 +0000
Message-ID: <3392.c51111939@nixpkgs.nixlore.dev>
In-Reply-To: <3392@nixpkgs.nixlore.dev>
References: <3392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3392#issuecomment-51111939
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric Okay, I checked, and there nearly no way to keep the index while making it deterministic.

The git index contains the ctime of all the files in the index, and there is no way to change the ctime. The only solution would be to the binary index file to remove the dates, but I really don't feel like editing a binary file.

So, do you think this is mergeable? Or should I use dd to write zeroes instead of the times in the index files?

For future references, the index file format: http://git.kernel.org/cgit/git/git.git/tree/Documentation/technical/index-format.txt?id=HEAD
