From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rewrite chroot-user.rb in C/C++
Date: Wed, 28 Sep 2016 18:39:06 +0000
Message-ID: <19047.c250259642@nixpkgs.nixlore.dev>
In-Reply-To: <19047@nixpkgs.nixlore.dev>
References: <19047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19047#issuecomment-250259642
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar why do we have to retain user id?

```
# ./userns_child_exec -U -z whoami
About to exec whoami
root

# ./userns_child_exec -U -z touch foo
About to exec touch

# ./userns_child_exec -U -z ls -l foo
About to exec ls
-rw-r--r-- 1 root root     0 28. Sep 20:29 foo

# ls -l foo
-rw-r--r-- 1 groxxda users     0 28. Sep 20:29 foo
```
