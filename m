From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.15 -> 10.3.17
Date: Thu, 15 Aug 2019 12:02:38 +0000
Message-ID: <63355.c521617645@nixpkgs.nixlore.dev>
In-Reply-To: <63355@nixpkgs.nixlore.dev>
References: <63355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63355#issuecomment-521617645
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did you move `libmysqlclient.so` from `lib` to `lib/mysql`? It seems wrong.

In package mariadb.connector-c file libmysqlclient.so located in lib/mysql/
```
ls -lah ./result/lib/mysql/ | grep libmysqlclient.so 
lrwxrwxrwx 31 root root   13 янв  1  1970 libmysqlclient.so -> libmariadb.so
```
Made similarly here.
Or is it wrong?
