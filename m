From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler: hash mismatch of source
Date: Sat, 21 Feb 2015 10:51:14 +0000
Message-ID: <6326.c75366503@nixpkgs.nixlore.dev>
In-Reply-To: <6326@nixpkgs.nixlore.dev>
References: <6326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6326#issuecomment-75366503
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan I have not set `useChroot`, so it's using the default value. Should I set it to `true` and try again?

I checked the bundler repo to see whether there are any git hooks used, and it seems there are no hooks (only samples) in the `.git/hooks` directory:

```
zed@shinji:~/tmp/bundler/.git/hooks$ ls -la
total 48
drwxr-xr-x 2 zed zed 4096 Feb 21 11:56 .
drwxr-xr-x 8 zed zed 4096 Feb 21 11:57 ..
-rwxr-xr-x 1 zed zed  452 Feb 21 11:55 applypatch-msg.sample
-rwxr-xr-x 1 zed zed  896 Feb 21 11:55 commit-msg.sample
-rwxr-xr-x 1 zed zed  189 Feb 21 11:55 post-update.sample
-rwxr-xr-x 1 zed zed  398 Feb 21 11:55 pre-applypatch.sample
-rwxr-xr-x 1 zed zed 1642 Feb 21 11:55 pre-commit.sample
-rwxr-xr-x 1 zed zed 1239 Feb 21 11:55 prepare-commit-msg.sample
-rwxr-xr-x 1 zed zed 1352 Feb 21 11:55 pre-push.sample
-rwxr-xr-x 1 zed zed 4898 Feb 21 11:55 pre-rebase.sample
-rwxr-xr-x 1 zed zed 3611 Feb 21 11:55 update.sample
```
