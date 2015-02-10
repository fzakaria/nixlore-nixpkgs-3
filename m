From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The MySql 5.5.40 download URL is broken for me
Date: Tue, 10 Feb 2015 01:56:55 +0000
Message-ID: <6219.c73630450@nixpkgs.nixlore.dev>
In-Reply-To: <6219@nixpkgs.nixlore.dev>
References: <6219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6219#issuecomment-73630450
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the website links to http://cdn.mysql.com/archives/mysql-5.5/mysql-5.5.40.tar.gz now. I'm not sure how best to update the mirrors file to point at the new location without rebuilding the world, though. I can change it to a fixed url for now. Anyone have opinions?

To clarify, the mirrors entry is:

``` nix
  mysql = [
    http://mysql.mirrors.pair.com/Downloads/
    http://cdn.mysql.com/Downloads/
  ];
```
