From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build node-webkit, electron from source
Date: Sat, 30 Sep 2023 18:53:57 +0000
Message-ID: <17073.c1741836119@nixpkgs.nixlore.dev>
In-Reply-To: <17073@nixpkgs.nixlore.dev>
References: <17073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17073#issuecomment-1741836119
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking at building electron from source. It looks like the most complicated part is actually downloading the source code, since it wants you to use gclient, which download a lot of binary dependencies. The easiest way around this may be to reimplement the cloning parts of gclient in a simpler script.

If I don't find a way to optimize the git downloads it will probably also involve dowloading over 50GiB of objects, though I think googlesource lets you download archives of revisions.
