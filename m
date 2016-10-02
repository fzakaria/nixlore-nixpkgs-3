From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many of our NixOS services run as root and shouldn't
Date: Sun, 02 Oct 2016 16:16:56 +0000
Message-ID: <11908.c250979432@nixpkgs.nixlore.dev>
In-Reply-To: <11908@nixpkgs.nixlore.dev>
References: <11908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11908#issuecomment-250979432
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many services need to bind to a port < 1024 and require either running as root (and maybe dropping the privileges), some iptables forwarding trick or a capabilities setting. This restriction was considered a security feature but actually makes things worse and it's still here basically for no other reason than the historical one. It can be disable in the kernel with
```
#define PROT_SOCK 0
```
What do you think about it?
