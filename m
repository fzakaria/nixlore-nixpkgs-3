From: "adrianopol" <adrianopol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to fix "warning: not applying UID change ..." warnings
Date: Thu, 12 Jan 2023 10:17:01 +0000
Message-ID: <19599.c1380104860@nixpkgs.nixlore.dev>
In-Reply-To: <19599@nixpkgs.nixlore.dev>
References: <19599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19599#issuecomment-1380104860
X-GitHub-Login: adrianopol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just leave it here: I was trying to change a normal user's ID by setting `users.users.somename.uid = 1234;`, but `nixos-rebuild switch` failed to do it with the same warning even after making `chown -R 1234:users /home/someuser`. In order to make it work you should also change the UID in /etc/passwd:
```
someuser:x:1234:100::/home/...
```
