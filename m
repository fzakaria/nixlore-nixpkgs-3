From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive broken because mirrors are down
Date: Thu, 01 Feb 2018 15:31:03 +0000
Message-ID: <24683.c362301609@nixpkgs.nixlore.dev>
In-Reply-To: <24683@nixpkgs.nixlore.dev>
References: <24683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24683#issuecomment-362301609
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the affiliation of http://146.185.144.154 ? It it on AWS or something?

Likely not AWS
```sh
$ dig -x 146.185.144.154  

; <<>> DiG 9.11.2-P1 <<>> -x 146.185.144.154
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 41548
;; flags: qr rd ra; QUERY: 1, ANSWER: 1, AUTHORITY: 0, ADDITIONAL: 1

;; OPT PSEUDOSECTION:
; EDNS: version: 0, flags:; udp: 1232
; COOKIE: d49552c1dbc98b3939469c9e5a73326199b4173a36c5e790 (good)
;; QUESTION SECTION:
;154.144.185.146.in-addr.arpa.	IN	PTR

;; ANSWER SECTION:
154.144.185.146.in-addr.arpa. 1800 IN	PTR	lists.aspid.ru.

;; Query time: 123 msec
;; SERVER: 192.168.178.1#53(192.168.178.1)
;; WHEN: Thu Feb 01 16:29:37 CET 2018
;; MSG SIZE  rcvd: 113
```
