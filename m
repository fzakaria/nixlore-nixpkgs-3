From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow (possible infinite recursion) depending on type of git checkout
Date: Sat, 02 Feb 2019 01:53:02 +0000
Message-ID: <42379.c459924030@nixpkgs.nixlore.dev>
In-Reply-To: <42379@nixpkgs.nixlore.dev>
References: <42379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42379#issuecomment-459924030
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into this on occasion as well. Today I figured out that `mv -iv .git .gitout` makes the rebuild work; then `mv -iv .gitout .git` to put it back after.  No real insight on *why* it sometimes fails when it's a git repo though.  :-/
