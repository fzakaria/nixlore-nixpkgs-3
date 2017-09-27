From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose suddenly needs sudo
Date: Wed, 27 Sep 2017 21:31:50 +0000
Message-ID: <26023.c332661777@nixpkgs.nixlore.dev>
In-Reply-To: <26023@nixpkgs.nixlore.dev>
References: <26023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26023#issuecomment-332661777
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this with:
```
[nix-shell:~/dev/nixpkgs-tmp]$ cat docker-compose.yml 
version: '3'
services:
  web:
    build: .
    ports:
     - "5000:5000"
  redis:
    image: "redis:alpine"

[nix-shell:~/dev/nixpkgs-tmp]$ cat Dockerfile 
FROM python:3.4-alpine
CMD ["echo", "hello"]
```

Building and `up` work fine as user normally as well as after suspending.

Please re-open if you still have this issue and have a reproduction case.
