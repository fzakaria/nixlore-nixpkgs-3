From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cache.nixos.org is slow
Date: Sat, 12 Dec 2015 21:07:59 +0000
Message-ID: <11669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11669
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
dig identity.cloudfront.net                            

; <<>> DiG 9.10.3 <<>> identity.cloudfront.net
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 4877
;; flags: qr rd ra; QUERY: 1, ANSWER: 1, AUTHORITY: 0, ADDITIONAL: 0

;; QUESTION SECTION:
;identity.cloudfront.net.   IN  A

;; ANSWER SECTION:
identity.cloudfront.net. 60 IN  A   216.137.58.22

;; Query time: 26 msec
;; SERVER: 192.168.2.1#53(192.168.2.1)
;; WHEN: Sat Dec 12 22:01:50 CET 2015
;; MSG SIZE  rcvd: 57
```
```
dig resolver-identity.cloudfront.net                   

; <<>> DiG 9.10.3 <<>> resolver-identity.cloudfront.net
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 18253
;; flags: qr rd ra; QUERY: 1, ANSWER: 1, AUTHORITY: 0, ADDITIONAL: 0

;; QUESTION SECTION:
;resolver-identity.cloudfront.net. IN   A

;; ANSWER SECTION:
resolver-identity.cloudfront.net. 10 IN A   217.237.150.211

;; Query time: 36 msec
;; SERVER: 192.168.2.1#53(192.168.2.1)
;; WHEN: Sat Dec 12 22:02:48 CET 2015
;; MSG SIZE  rcvd: 66
```
```
traceroute d7uri8nf7uskq.cloudfront.net                
traceroute to d7uri8nf7uskq.cloudfront.net (54.239.192.150), 30 hops max, 60 byte packets
 1  speedport.ip (192.168.2.1)  1.278 ms  1.495 ms  2.548 ms
 2  217.0.118.217 (217.0.118.217)  8.765 ms  12.406 ms  12.839 ms
 3  87.186.236.98 (87.186.236.98)  20.143 ms  20.154 ms  20.498 ms
 4  hh-ea8-i.HH.DE.NET.DTAG.DE (62.154.32.129)  20.499 ms  22.643 ms  22.859 ms
 5  80.150.168.162 (80.150.168.162)  22.305 ms  24.275 ms  24.823 ms
 6  hbg-bb4-link.telia.net (213.155.135.88)  25.914 ms  25.673 ms hbg-bb4-link.telia.net (213.155.135.86)  28.166 ms
 7  * war-b1-link.telia.net (62.115.135.181)  38.376 ms  119.537 ms
 8  amazon-ic-314735-war-b1.c.telia.net (62.115.61.54)  119.541 ms  119.654 ms  120.236 ms
 9  * * *
10  * * *
11  * * *
12  * * *
13  * * *
14  * * *
15  * * *
16  * * *
17  * * *
18  * * *
19  * * *
20  * * *
21  * * *
22  * * *
23  * * *
24  * * *
25  * * *
26  * * *
27  * * *
28  * * *
29  * * *
30  * * *
```
```
GET /nar/0wqaxzz0ncyaln14a6y96jl44dgw4pcqspp7i796cwnava3asym2.nar.xz HTTP/1.1
> Host: cache.nixos.org
> User-Agent: curl/7.44.0
> Accept: */*
> 
< HTTP/1.1 200 OK
< Content-Type: binary/octet-stream
< Content-Length: 363884868
< Connection: keep-alive
< Date: Sat, 12 Dec 2015 21:05:42 GMT
< Last-Modified: Sat, 14 Nov 2015 02:03:38 GMT
< ETag: "d87c74ce1fd0b0f9ec17c9e11c20846f"
< Accept-Ranges: bytes
< Server: AmazonS3
< X-Cache: Miss from cloudfront
< Via: 1.1 32294e73a3d237ffeda0b4efd727e8a2.cloudfront.net (CloudFront)
< X-Amz-Cf-Id: vEN3QX1OM7GZwlYfoPdyUMKAn5YDpPV0bWZyApSr3jD-qhfrK2iKXA==
```
cc @rbvermaa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11669
