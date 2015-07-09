From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too slow downloads from cache
Date: Thu, 09 Jul 2015 12:49:38 +0000
Message-ID: <8502.c119951486@nixpkgs.nixlore.dev>
In-Reply-To: <8502@nixpkgs.nixlore.dev>
References: <8502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8502#issuecomment-119951486
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Report based on http://s3.amazonaws.com/aws-cloudfront-testing/CustomerTesting.html :
```
# dig identity.cloudfront.net

; <<>> DiG 9.7.2-P3 <<>> identity.cloudfront.net
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 64984
;; flags: qr rd ra; QUERY: 1, ANSWER: 1, AUTHORITY: 0, ADDITIONAL: 0

;; QUESTION SECTION:
;identity.cloudfront.net.       IN      A

;; ANSWER SECTION:
identity.cloudfront.net. 60     IN      A       54.240.150.22

;; Query time: 38 msec
;; SERVER: 127.0.0.1#53(127.0.0.1)
;; WHEN: Thu Jul  9 12:40:55 2015
;; MSG SIZE  rcvd: 57

# dig resolver-identity.cloudfront.net

; <<>> DiG 9.7.2-P3 <<>> resolver-identity.cloudfront.net
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 42501
;; flags: qr rd ra; QUERY: 1, ANSWER: 1, AUTHORITY: 0, ADDITIONAL: 0

;; QUESTION SECTION:
;resolver-identity.cloudfront.net. IN   A

;; ANSWER SECTION:
resolver-identity.cloudfront.net. 10 IN A       85.62.229.81

;; Query time: 39 msec
;; SERVER: 127.0.0.1#53(127.0.0.1)
;; WHEN: Thu Jul  9 12:41:43 2015
;; MSG SIZE  rcvd: 66

# traceroute d7uri8nf7uskq.cloudfront.net
traceroute to d7uri8nf7uskq.cloudfront.net (54.230.61.50), 30 hops max, 60 byte packets
 1  picdelesbruixes.xxxxxxx.intern (192.168.33.1)  0.401 ms  0.541 ms  0.709 ms
 2  192.168.128.254 (192.168.128.254)  2.970 ms  3.020 ms  3.066 ms
 3  anella-parcudg.cesca.es (84.89.2.253)  4.915 ms  5.024 ms  8.589 ms
 4  94.229.195.1 (94.229.195.1)  6.193 ms  6.876 ms  7.344 ms
 5  212.31.32.14 (212.31.32.14)  7.392 ms  7.437 ms  7.487 ms
 6  84.76.248.5 (84.76.248.5)  7.516 ms  5.746 ms  5.832 ms
 7  10.34.220.17 (10.34.220.17)  5.362 ms  5.426 ms  5.537 ms
 8  * * *
 9  10.34.34.225 (10.34.34.225)  10.286 ms  10.399 ms  8.219 ms
10  81.52.188.113 (81.52.188.113)  7.155 ms  7.979 ms  7.973 ms
11  tengige0-6-0-1.barcr4.Barcelona.opentransit.net (193.251.132.122)  6.920 ms tengige0-7-0-10.barcr4.Barcelona.opentransit.net (193.251.242.30)  9.039 ms tengige0-6-0-5.barcr4.Barcelona.opentransit.net (193.251.240.53)  10.658 ms
12  tengige0-5-0-9.madtr1.Madrid.opentransit.net (193.251.128.40)  18.799 ms  16.365 ms  16.224 ms
13  gigabitethernet4-0-2.madcr3.Madrid.opentransit.net (193.251.131.246)  14.733 ms  14.686 ms  14.698 ms
14  mad-b2-link.telia.net (213.248.78.121)  13.399 ms  13.776 ms  13.843 ms
15  mad-b2-link.telia.net (62.115.139.187)  13.847 ms mad-b2-link.telia.net (62.115.139.133)  13.836 ms mad-b2-link.telia.net (62.115.139.119)  13.991 ms
16  a100row-ic-153783-mad-b1.c.telia.net (80.239.195.94)  15.140 ms  14.985 ms  15.203 ms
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

# curl -w "time_namelookup: %{time_namelookup}\ntime_connect: %{time_connect}\ntime_appconnect: %{time_appconnect}\ntime_pretransfer: %{time_pretransfer}\ntime_redirect: %{time_redirect}\ntime_starttransfer: %{time_starttransfer}\ntime_total: %{time_total}\n" -v https://cache.nixos.org/nar/00gq5dxn728g6557w3jrs39mn43q709jsasd363wgy9fg8rcisgi.nar.xz -o /dev/null
*   Trying 54.230.62.218...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0* Connected to cache.nixos.org (54.230.62.218) port 443 (#0)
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
* TLSv1.2, TLS change cipher, Client hello (1):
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
< Date: Thu, 09 Jul 2015 10:04:31 GMT
< Last-Modified: Wed, 10 Jun 2015 21:59:05 GMT
< ETag: "3093a156fbce3aae2de004f94d570727"
< Accept-Ranges: bytes
< Server: AmazonS3
< Age: 9594
< X-Cache: Hit from cloudfront
< Via: 1.1 c8ebee7efad3aecca9e7749a90284b36.cloudfront.net (CloudFront)
< X-Amz-Cf-Id: yfKmoJh9VoApJkCBtcX7tmjd-V26ZvIMjtIkaNk5aXgyY_jX-y2ggA==
< 
{ [15933 bytes data]
 22 8187k   22 1805k    0     0   8281      0  0:16:52  0:03:43  0:13:09  9978
^C  # I Ctrl-C at 3:43. 1800KB downloaded, ~10KB/s, with some stalls, sometimes reaching 20KB/s.

# Retrying again, and showing the 'fast' case.

# curl -w "time_namelookup: %{time_namelookup}\ntime_connect: %{time_connect}\ntime_appconnect: %{time_appconnect}\ntime_pretransfer: %{time_pretransfer}\ntime_redirect: %{time_redirect}\ntime_starttransfer: %{time_starttransfer}\ntime_total: %{time_total}\n" -v https://cache.nixos.org/nar/00gq5dxn728g6557w3jrs39mn43q709jsasd363wgy9fg8rcisgi.nar.xz -o /dev/null
*   Trying 54.230.63.229...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0* Connected to cache.nixos.org (54.230.63.229) port 443 (#0)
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
* TLSv1.2, TLS change cipher, Client hello (1):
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
< Date: Thu, 09 Jul 2015 10:04:31 GMT
< Last-Modified: Wed, 10 Jun 2015 21:59:05 GMT
< ETag: "3093a156fbce3aae2de004f94d570727"
< Accept-Ranges: bytes
< Server: AmazonS3
< Age: 9851
< X-Cache: Hit from cloudfront
< Via: 1.1 fe90d926e9e3c9e262718a54401ef0d0.cloudfront.net (CloudFront)
< X-Amz-Cf-Id: gbb7bU9TOOjCs_4-41AZSlzDmdZbx9df3Ya7kIskFnA3xJ4fsMuTAg==
< 
{ [6450 bytes data]
100 8187k  100 8187k    0     0  1116k      0  0:00:07  0:00:07 --:--:-- 1101k
* Connection #0 to host cache.nixos.org left intact
time_namelookup: 0,001
time_connect: 0,016
time_appconnect: 0,092
time_pretransfer: 0,093
time_redirect: 0,000
time_starttransfer: 0,116
time_total: 7,332

```
