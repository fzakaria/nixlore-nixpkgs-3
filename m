From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME breaks in 17.03 stable
Date: Sat, 01 Apr 2017 11:58:07 +0000
Message-ID: <24529.c290915601@nixpkgs.nixlore.dev>
In-Reply-To: <24529@nixpkgs.nixlore.dev>
References: <24529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24529#issuecomment-290915601
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at `/etc/systemd/system/acme-example.com.service`, I see `User=nginx`, but the dir it wants to write to is writable only by root:

```
ls -lah /var/lib/acme/acme-challenge/.well-known/acme-challenge/
drwxr-xr-x 2 root root 4.0K Apr  1 11:54 .
```
