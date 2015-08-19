From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too slow downloads from cache
Date: Wed, 19 Aug 2015 13:08:22 +0000
Message-ID: <8502.c132585081@nixpkgs.nixlore.dev>
In-Reply-To: <8502@nixpkgs.nixlore.dev>
References: <8502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8502#issuecomment-132585081
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
example client ip: 84.89.61.89
------------------
$ dig resolver-identity.cloudfront.net

; <<>> DiG 9.7.2-P3 <<>> resolver-identity.cloudfront.net
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 34859
;; flags: qr rd ra; QUERY: 1, ANSWER: 1, AUTHORITY: 0, ADDITIONAL: 0

;; QUESTION SECTION:
;resolver-identity.cloudfront.net. IN   A

;; ANSWER SECTION:
resolver-identity.cloudfront.net. 10 IN A       85.62.233.81

;; Query time: 38 msec
;; SERVER: 127.0.0.1#53(127.0.0.1)
;; WHEN: Wed Aug 19 14:42:00 2015
;; MSG SIZE  rcvd: 66

---------
$ curl -v https://cache.nixos.org/nar/00gq5dxn728g6557w3jrs39mn43q709jsasd363wgy9fg8rcisgi.nar.xz > /dev/null
*   Trying 54.230.61.109...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0* Connected to cache.nixos.org (54.230.61.109) port 443 (#0)
* Cipher selection: ALL:!EXPORT:!EXPORT40:!EXPORT56:!aNULL:!LOW:!RC4:@STRENGTH
* successfully set certificate verify locations:
*   CAfile: /etc/ssl/certs/ca-bundle.crt
  CApath: none
* TLSv1.2, TLS handshake, Client hello (1):
} [512 bytes data]
* TLSv1.2, TLS handshake, Server hello (2):
{ [74 bytes data]
* NPN, negotiated HTTP1.1
* TLSv1.2, TLS handshake, CERT (11):
{ [2318 bytes data]
* TLSv1.2, TLS handshake, Server key exchange (12):
{ [333 bytes data]
* TLSv1.2, TLS handshake, Server finished (14):
{ [4 bytes data]
* TLSv1.2, TLS handshake, Client key exchange (16):
} [70 bytes data]
* TLSv1.2, TLS change cipher, Client hello (1):
} [1 bytes data]
* TLSv1.2, TLS handshake, Unknown (67):
} [36 bytes data]
* TLSv1.2, TLS handshake, Finished (20):
} [16 bytes data]
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0* TLSv1.2, TLS change cipher, Client hello (1):
{ [1 bytes data]
* TLSv1.2, TLS handshake, Finished (20):
{ [16 bytes data]
* SSL connection using TLSv1.2 / ECDHE-RSA-AES128-GCM-SHA256
* Server certificate:
*        subject: serialNumber=752rFkZx9v83NlhSL4X71NxpvGYjbLUO; OU=GT33120842; OU=See www.rapidssl.com/resources/cps (c)14; OU=Domain Control Validated - RapidSSL(R); CN=cache.nixos.org
*        start date: 2014-10-21 19:51:27 GMT
*        expire date: 2015-10-25 00:40:09 GMT
*        subjectAltName: cache.nixos.org matched
*        issuer: C=US; O=GeoTrust, Inc.; CN=RapidSSL CA
*        SSL certificate verify ok.
> GET /nar/00gq5dxn728g6557w3jrs39mn43q709jsasd363wgy9fg8rcisgi.nar.xz HTTP/1.1
> Host: cache.nixos.org
> User-Agent: curl/7.42.1
> Accept: */*
> 
< HTTP/1.1 200 OK
< Content-Type: binary/octet-stream
< Content-Length: 8384088
< Connection: keep-alive
< Date: Wed, 19 Aug 2015 12:43:40 GMT
< Last-Modified: Wed, 10 Jun 2015 21:59:05 GMT
< ETag: "3093a156fbce3aae2de004f94d570727"
< Accept-Ranges: bytes
< Server: AmazonS3
< Age: 10
< X-Cache: Hit from cloudfront
< Via: 1.1 1b0e2c12e43b797479be5ac44b57db2c.cloudfront.net (CloudFront)
< X-Amz-Cf-Id: 7DB7xdIilTKdtg7XEh1KzPhMCifJv9zBEDC6DikZW9QYS64wu-hkpQ==
< 
{ [13694 bytes data]
100 8187k  100 8187k    0     0  12627      0  0:11:03  0:11:03 --:--:-- 37046
* Connection #0 to host cache.nixos.org left intact

-------------
# mtr -n -c 400 -r 54.230.61.109
HOST: comanegra                   Loss%   Snt   Last   Avg  Best  Wrst StDev
  1.|-- 192.168.33.1               0.0%   400    0.4   0.4   0.4   1.3   0.1
  2.|-- 192.168.128.254            0.0%   400    0.7   0.6   0.6   3.6   0.2
  3.|-- 84.89.2.253                0.0%   400    6.7   6.0   3.6  19.5   1.9
  4.|-- 94.229.195.1               0.0%   400    4.1   7.8   3.9 197.3  17.4
  5.|-- 212.31.32.14               0.0%   400    5.5  16.4   3.8 201.8  37.7
  6.|-- 84.76.248.5                0.0%   400    4.3  10.5   4.0 376.7  30.9
  7.|-- 10.34.220.17               0.0%   400    5.4   6.1   4.4  60.0   4.2
  8.|-- ???                       100.0   400    0.0   0.0   0.0   0.0   0.0
  9.|-- 10.34.34.225               0.0%   400   11.2   7.1   5.1  25.5   2.8
 10.|-- 81.52.188.113              8.2%   400    5.8   6.1   4.9  37.8   2.6
 11.|-- 193.251.242.154            0.0%   400    7.0   7.4   4.7  17.1   2.3
 12.|-- 193.251.242.93             0.0%   400   21.5  15.6  12.7  24.7   2.2
 13.|-- 81.52.200.206              0.0%   400   17.4  15.6  12.8  24.5   2.2
 14.|-- 193.251.243.33             0.0%   400   15.9  31.8  13.4 151.0  32.2
 15.|-- 213.248.78.121             0.0%   400   13.3  14.7  13.0  29.2   2.8
 16.|-- 62.115.139.191             0.0%   400   13.8  15.1  13.6  28.9   2.5
 17.|-- 80.239.195.94              3.2%   400   14.1  15.4  14.0  51.8   3.5
 18.|-- 54.230.61.109              3.2%   400   14.2  15.3  14.0  23.8   2.2

```
