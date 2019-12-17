From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Tue, 17 Dec 2019 17:13:55 +0000
Message-ID: <56255.c566659290@nixpkgs.nixlore.dev>
In-Reply-To: <56255@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#issuecomment-566659290
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli yes, correct work:
`ls -lah /var/lib/acme`
```
итого 16K
drwxr-xr-x  4 root  root  4,0K дек 17 20:07 .
drwxr-xr-x 26 root  root  4,0K дек 17 20:10 ..
drwxr-xr-x  3 root  root  4,0K дек 17 20:07 acme-challenge
drwxr-xr-x  2 nginx nginx 4,0K дек 17 20:07 test1.example-stie
```
`ls -lah /var/lib/acme/test1.example-stie`
```
итого 32K
drwxr-xr-x 2 nginx nginx 4,0K дек 17 20:07 .
drwxr-xr-x 4 root  root  4,0K дек 17 20:07 ..
-rw-r--r-- 1 nginx nginx 3,1K дек 17 20:07 account_key.json
-rw-r--r-- 1 nginx nginx  912 дек 17 20:07 account_reg.json
-rwx------ 1 nginx nginx 3,9K дек 17 20:07 fullchain.pem
-rwx------ 1 nginx nginx 7,1K дек 17 20:07 full.pem
-rwx------ 1 nginx nginx 3,2K дек 17 20:07 key.pem
```
