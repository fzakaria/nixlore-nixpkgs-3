From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Wed, 27 Dec 2017 15:35:03 +0000
Message-ID: <33106.c354130549@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354130549
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking about this, chrootenv should just replicate whatever is in user's root, and if includes a broken symlink, so be it. It also fails to clean up, which should never happen.
