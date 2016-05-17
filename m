From: "boobiesinc" <boobiesinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsodium: download url cannot be resolved (DNS)
Date: Tue, 17 May 2016 10:48:41 +0000
Message-ID: <15515.c219683318@nixpkgs.nixlore.dev>
In-Reply-To: <15515@nixpkgs.nixlore.dev>
References: <15515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15515#issuecomment-219683318
X-GitHub-Login: boobiesinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, looks like it must be a temporary fail in google's dns servers, because these ones seem to work:
```

; <<>> DiG 9.10.3-P4 <<>> @209.244.0.3 download.libsodium.org
; (1 server found)
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 15669
;; flags: qr rd ra; QUERY: 1, ANSWER: 1, AUTHORITY: 0, ADDITIONAL: 1

;; OPT PSEUDOSECTION:
; EDNS: version: 0, flags:; udp: 8192
;; QUESTION SECTION:
;download.libsodium.org.        IN  A

;; ANSWER SECTION:
download.libsodium.org. 10000   IN  A   37.59.238.213

;; Query time: 72 msec
;; SERVER: 209.244.0.3#53(209.244.0.3)
;; WHEN: Tue May 17 13:46:53 EEST 2016
;; MSG SIZE  rcvd: 67


; <<>> DiG 9.10.3-P4 <<>> @209.244.0.3 libsodium.org
; (1 server found)
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 62542
;; flags: qr rd ra; QUERY: 1, ANSWER: 1, AUTHORITY: 0, ADDITIONAL: 1

;; OPT PSEUDOSECTION:
; EDNS: version: 0, flags:; udp: 8192
;; QUESTION SECTION:
;libsodium.org.         IN  A

;; ANSWER SECTION:
libsodium.org.      10000   IN  A   37.59.238.213

;; Query time: 93 msec
;; SERVER: 209.244.0.3#53(209.244.0.3)
;; WHEN: Tue May 17 13:46:58 EEST 2016
;; MSG SIZE  rcvd: 58

```
or maybe those ones haven't updated yet and it'll soon stop working for those too.

**EDIT:** they fixed it now
