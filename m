From: "eisbaer-north" <eisbaer-north@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't forward port to vm
Date: Fri, 04 May 2018 06:39:46 +0000
Message-ID: <39908.c386516830@nixpkgs.nixlore.dev>
In-Reply-To: <39908@nixpkgs.nixlore.dev>
References: <39908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39908#issuecomment-386516830
X-GitHub-Login: eisbaer-north
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it creates a the nat rule 
```
chain nixos-nat-pre (1 references)
target     prot opt source               destination         
DNAT       tcp  --  anywhere             anywhere             tcp dpt:optocontrol to:192.168.122.122:22
```
but when i try to ssh into the vm with `ssh user@host -p 22001` the connection is refused
