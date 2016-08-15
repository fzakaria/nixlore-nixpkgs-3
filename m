From: "swarren83" <swarren83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect Home Directory Permissions
Date: Mon, 15 Aug 2016 14:32:23 +0000
Message-ID: <10888.c239817151@nixpkgs.nixlore.dev>
In-Reply-To: <10888@nixpkgs.nixlore.dev>
References: <10888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10888#issuecomment-239817151
X-GitHub-Login: swarren83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this is still occurring.

NixOS Version: 16.09.git.f191b65 (Flounder)

```
[root@nixos:~]# ls -lah /home/
total 12K
drwxr-xr-x  3 root root 4.0K Aug 15 09:27 .
drwxr-xr-x 16 root root 4.0K Aug  9 12:40 ..
drwx------  3 root root 4.0K Aug 15 09:27 foo

[root@nixos:~]# ls -lah /home/foo/
total 12K
drwx------ 3 root     root  4.0K Aug 15 09:27 .
drwxr-xr-x 3 root     root  4.0K Aug 15 09:27 ..
drwx------ 2 username users 4.0K Aug 15 09:27 username

[root@nixos:~]# su - username
No directory, logging in with HOME=/

[username@nixos:/]$ touch test
touch: cannot touch 'test': Permission denied

[username@nixos:/]$
```
