From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grantpt failed: Operation not permitted
Date: Mon, 01 Aug 2016 13:54:34 +0000
Message-ID: <17284.c236586859@nixpkgs.nixlore.dev>
In-Reply-To: <17284@nixpkgs.nixlore.dev>
References: <17284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17284#issuecomment-236586859
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed this by adding the line 

```
    extraGroups= [ "tty" ];
```

to my user definition in /etc/nixos/configuration.nix
