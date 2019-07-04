From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb: duplicating binary files in client and server packages
Date: Thu, 04 Jul 2019 20:22:18 +0000
Message-ID: <63723.c508570057@nixpkgs.nixlore.dev>
In-Reply-To: <63723@nixpkgs.nixlore.dev>
References: <63723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63723#issuecomment-508570057
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to build the package with server+client and only client?
Is this variant bad?
```
  environment.systemPackages = with pkgs; [
    mariadb.server mariadb.client
  ];
```
