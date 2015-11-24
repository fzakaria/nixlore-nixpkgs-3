From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build rust package with non crates.io dependencies
Date: Tue, 24 Nov 2015 19:53:50 +0000
Message-ID: <11237.c159387071@nixpkgs.nixlore.dev>
In-Reply-To: <11237@nixpkgs.nixlore.dev>
References: <11237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11237#issuecomment-159387071
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've fixed this in 799f0f1f239b00177b72322e261ab350647dbd60 (pushed to master branch, should be available in the unstable channel in the next update).

It was due to the slash (`/` character) in the branch name. It caused cargo to create the `.git` directory in the git checkout one level deeper in the filesystem tree.
