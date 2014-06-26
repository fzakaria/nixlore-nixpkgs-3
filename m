From: "akc" <akc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-annex doesn't find gpg
Date: Thu, 26 Jun 2014 23:57:53 +0000
Message-ID: <3103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3103
X-GitHub-Login: akc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the exact problem is here, but I believe exit code 127 means "command not found".

```
$ git annex copy somefile --to=server
copy somefile (gpg) 
git-annex: user error (gpg ["--batch","--no-tty","--use-agent","--quiet","--trust-model","always","--decrypt"] exited 127)
failed
git-annex: copy: 1 failed
```

I'm currently using git-annex version 5.20140613 (latest in nixos). I've had git-annex working with some earlier version, but I'm not sure which one that was.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3103
