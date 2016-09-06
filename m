From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RescueTime doesn't work due to SSL CA certificates
Date: Tue, 06 Sep 2016 12:19:08 +0000
Message-ID: <18314.c244932734@nixpkgs.nixlore.dev>
In-Reply-To: <18314@nixpkgs.nixlore.dev>
References: <18314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18314#issuecomment-244932734
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strace -f -eopen` and a bunch of filtering shows:

```
open("/home/timbeaudet/rescuetime-dependencies/openssl/openssl.cnf", O_RDONLY) = -1 ENOENT (No such file or directory)
```

Which looks suspcious (I am not timbeaudet!)
