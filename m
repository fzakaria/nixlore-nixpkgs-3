From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: Fixes #39200
Date: Sat, 21 Apr 2018 06:11:55 +0000
Message-ID: <39203.c383270932@nixpkgs.nixlore.dev>
In-Reply-To: <39203@nixpkgs.nixlore.dev>
References: <39203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39203#issuecomment-383270932
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That depends. If someone packages something with sources from gitlab.com, used fetchFromGitLab and got the wrong sources (not matching the rev/tag he wrote in the nix expression), which could happen with the old url, then the hash would change if nix would redownload the source with the new url. It will get the correct sources this time and the hash would change. I hope this is a rare incident and this is exactly, what we want to try to avoid in the future.

But I can't be sure, whether gitlab.com changes the behaviour of its endpoints again in the future.
