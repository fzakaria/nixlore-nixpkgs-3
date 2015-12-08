From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redmine service fails to start
Date: Tue, 08 Dec 2015 22:11:22 +0000
Message-ID: <11560.c163034325@nixpkgs.nixlore.dev>
In-Reply-To: <11560@nixpkgs.nixlore.dev>
References: <11560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11560#issuecomment-163034325
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does it complain about config/database.yml? It seems to setup by the NixOS module just fine (to my untrained eyes):

```
$ ls -l /var/redmine/config/database.yml
lrwxrwxrwx 1 root root 56 Dec  8 23:04 /var/redmine/config/database.yml -> /nix/store/i46zxflb4fjrnzf3vqhdvhw96g0lpd3a-database.yml
$ cat /var/redmine/config/database.yml
production:
  adapter: postgresql
  database: redmine
  host: 127.0.0.1
  password: mypassword
  username: redmine
  encoding: utf8
```
