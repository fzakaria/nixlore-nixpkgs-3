From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.moto's dependencies collide with each other
Date: Tue, 23 Jul 2019 22:39:12 +0000
Message-ID: <65287.c514409454@nixpkgs.nixlore.dev>
In-Reply-To: <65287@nixpkgs.nixlore.dev>
References: <65287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65287#issuecomment-514409454
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For python2, you will need to do something similar to https://github.com/NixOS/nixpkgs/issues/36368 where you do  `python.mkEnv { .... , ignoreCollisions = true; };`

Unfortunately with namespace packages and python2, there's no way to avoid this :(
