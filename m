From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex doesn't find gpg
Date: Tue, 08 Jul 2014 13:57:46 +0000
Message-ID: <3103.c48339050@nixpkgs.nixlore.dev>
In-Reply-To: <3103@nixpkgs.nixlore.dev>
References: <3103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3103#issuecomment-48339050
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no one correct solution here.  One could argue that the path to `gpg1` should be baked into the git-annex binary to ensure that gpg can be used regardless of what people have in their $PATH. At the same time, one could argue that it's nice to have these kind of "optional" run-time dependencies because it keeps the git-annex closure small (for some definition of "small", because I believe git-annex's closure is actually quite large already).

If anyone feels strongly about this issue one way or another, I'd be happy to go either way. As is, I'd opt not to change anything, simply because that's the path of least effort. :-)
