From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchGit does not find private git repo
Date: Fri, 12 Jul 2019 03:41:44 +0000
Message-ID: <35383.c510733000@nixpkgs.nixlore.dev>
In-Reply-To: <35383@nixpkgs.nixlore.dev>
References: <35383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35383#issuecomment-510733000
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhess, thanks getting warmer! Now I get,
```
Could not create directory '/home/tbenst/.ssh'.
Host key verification failed.
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```
This directory already exists. `nixbld1` doesn't have access to it, as it's not part of the `users` group. Do I really need to add nixbld1 to users? it could then access my home directory.
