From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eduroam SSL incompatibilities
Date: Sat, 31 Aug 2019 12:15:10 +0000
Message-ID: <67540.c526825835@nixpkgs.nixlore.dev>
In-Reply-To: <67540@nixpkgs.nixlore.dev>
References: <67540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67540#issuecomment-526825835
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, the TLS handshake does surprisingly finish...
It might not be an IPv6 issue then as there is a response from the server (but at the same time your setup does wok via IPv4). From your output it does seem like it's an issue with OpenSSL but it's strange that it works via IPv4 (but maybe the IPv4 server uses a different TLS configuration, etc.).

This is my output for the IPv6 addresses from your `curl` and `host` output:
```
$ curl -v -I --resolve "*:443:[2a04:4e42:46::729]" https://cache.nixos.org/
* Expire in 0 ms for 6 (transfer 0xa73470)
* Added *:443:[2a04:4e42:46::729] to DNS cache
* RESOLVE *:443 is wildcard, enabling wildcard checks
* Hostname cache.nixos.org was found in DNS cache
*   Trying 2a04:4e42:46::729...
* TCP_NODELAY set
* Expire in 200 ms for 4 (transfer 0xa73470)
* Connected to cache.nixos.org (2a04:4e42:46::729) port 443 (#0)
* ALPN, offering h2
* ALPN, offering http/1.1
* Cipher selection: ALL:!EXPORT:!EXPORT40:!EXPORT56:!aNULL:!LOW:!RC4:@STRENGTH
* TLSv1.2 (OUT), TLS header, Certificate Status (22):
* TLSv1.2 (OUT), TLS handshake, Client hello (1):
* TLSv1.2 (IN), TLS handshake, Server hello (2):
* TLSv1.2 (IN), TLS handshake, Certificate (11):
* TLSv1.2 (IN), TLS handshake, Server key exchange (12):
* TLSv1.2 (IN), TLS handshake, Server finished (14):
* TLSv1.2 (OUT), TLS handshake, Client key exchange (16):
* TLSv1.2 (OUT), TLS change cipher, Change cipher spec (1):
* TLSv1.2 (OUT), TLS handshake, Finished (20):
* TLSv1.2 (IN), TLS change cipher, Change cipher spec (1):
* TLSv1.2 (IN), TLS handshake, Finished (20):
* SSL connection using TLSv1.2 / ECDHE-RSA-AES128-GCM-SHA256
* ALPN, server accepted to use h2
* Server certificate:
*  subject: C=US; ST=California; L=San Francisco; O=Fastly, Inc.; CN=v2.shared.global.fastly.net
*  start date: Aug 26 18:01:15 2019 GMT
*  expire date: Feb 26 21:35:27 2020 GMT
*  subjectAltName: host "cache.nixos.org" matched cert's "cache.nixos.org"
*  issuer: C=BE; O=GlobalSign nv-sa; CN=GlobalSign CloudSSL CA - SHA256 - G3
*  SSL certificate verify ok.
* Using HTTP2, server supports multi-use
* Connection state changed (HTTP/2 confirmed)
* Copying HTTP/2 data in stream buffer to connection buffer after upgrade: len=0
* Using Stream ID: 1 (easy handle 0xa73470)
> HEAD / HTTP/2
> Host: cache.nixos.org
> User-Agent: curl/7.64.0
> Accept: */*
> 
* Connection state changed (MAX_CONCURRENT_STREAMS == 100)!
< HTTP/2 200 
HTTP/2 200 
< x-amz-id-2: wQIhUMzsTXjurEHfLGf6GAkfkBTb3o7jtHc2+G7i18ocSdqNc2KMEOIiH0nOWajJremoLnjKEmo=
x-amz-id-2: wQIhUMzsTXjurEHfLGf6GAkfkBTb3o7jtHc2+G7i18ocSdqNc2KMEOIiH0nOWajJremoLnjKEmo=
< x-amz-request-id: 46FC3830AD352B08
x-amz-request-id: 46FC3830AD352B08
< last-modified: Mon, 04 Jun 2018 15:10:14 GMT
last-modified: Mon, 04 Jun 2018 15:10:14 GMT
< etag: "21db5912cf3344f28b72f0b5894108d2"
etag: "21db5912cf3344f28b72f0b5894108d2"
< content-type: text/html
content-type: text/html
< server: AmazonS3
server: AmazonS3
< via: 1.1 varnish
via: 1.1 varnish
< accept-ranges: bytes
accept-ranges: bytes
< date: Sat, 31 Aug 2019 11:57:01 GMT
date: Sat, 31 Aug 2019 11:57:01 GMT
< via: 1.1 varnish
via: 1.1 varnish
< age: 106300
age: 106300
< x-served-by: cache-iad2139-IAD, cache-lga21942-LGA
x-served-by: cache-iad2139-IAD, cache-lga21942-LGA
< x-cache: HIT, HIT
x-cache: HIT, HIT
< x-cache-hits: 1, 1
x-cache-hits: 1, 1
< x-timer: S1567252622.652859,VS0,VE1
x-timer: S1567252622.652859,VS0,VE1
< content-length: 2267
content-length: 2267

< 
* Connection #0 to host cache.nixos.org left intact

$ curl -v -I --resolve "*:443:[2a04:4e42:31::729]" https://cache.nixos.org/
* Expire in 0 ms for 6 (transfer 0x1fd4470)
* Added *:443:[2a04:4e42:31::729] to DNS cache
* RESOLVE *:443 is wildcard, enabling wildcard checks
* Hostname cache.nixos.org was found in DNS cache
*   Trying 2a04:4e42:31::729...
* TCP_NODELAY set
* Expire in 200 ms for 4 (transfer 0x1fd4470)
* Connected to cache.nixos.org (2a04:4e42:31::729) port 443 (#0)
* ALPN, offering h2
* ALPN, offering http/1.1
* Cipher selection: ALL:!EXPORT:!EXPORT40:!EXPORT56:!aNULL:!LOW:!RC4:@STRENGTH
* TLSv1.2 (OUT), TLS header, Certificate Status (22):
* TLSv1.2 (OUT), TLS handshake, Client hello (1):
* TLSv1.2 (IN), TLS handshake, Server hello (2):
* TLSv1.2 (IN), TLS handshake, Certificate (11):
* TLSv1.2 (IN), TLS handshake, Server key exchange (12):
* TLSv1.2 (IN), TLS handshake, Server finished (14):
* TLSv1.2 (OUT), TLS handshake, Client key exchange (16):
* TLSv1.2 (OUT), TLS change cipher, Change cipher spec (1):
* TLSv1.2 (OUT), TLS handshake, Finished (20):
* TLSv1.2 (IN), TLS change cipher, Change cipher spec (1):
* TLSv1.2 (IN), TLS handshake, Finished (20):
* SSL connection using TLSv1.2 / ECDHE-RSA-AES128-GCM-SHA256
* ALPN, server accepted to use h2
* Server certificate:
*  subject: C=US; ST=California; L=San Francisco; O=Fastly, Inc.; CN=v2.shared.global.fastly.net
*  start date: Aug 26 18:01:15 2019 GMT
*  expire date: Feb 26 21:35:27 2020 GMT
*  subjectAltName: host "cache.nixos.org" matched cert's "cache.nixos.org"
*  issuer: C=BE; O=GlobalSign nv-sa; CN=GlobalSign CloudSSL CA - SHA256 - G3
*  SSL certificate verify ok.
* Using HTTP2, server supports multi-use
* Connection state changed (HTTP/2 confirmed)
* Copying HTTP/2 data in stream buffer to connection buffer after upgrade: len=0
* Using Stream ID: 1 (easy handle 0x1fd4470)
> HEAD / HTTP/2
> Host: cache.nixos.org
> User-Agent: curl/7.64.0
> Accept: */*
> 
* Connection state changed (MAX_CONCURRENT_STREAMS == 100)!
< HTTP/2 200 
HTTP/2 200 
[...]
```
So in my case it does work, but I could still hit other servers due to IP anycast and load-balancing.

Edit: The test above was still with OpenSSL 1.0.2, but it works with OpenSSL 1.1.1 as well:
```
* Connected to cache.nixos.org (2a04:4e42:31::729) port 443 (#0)
* ALPN, offering h2
* ALPN, offering http/1.1
* TLSv1.3 (OUT), TLS handshake, Client hello (1):
* TLSv1.3 (IN), TLS handshake, Server hello (2):
* TLSv1.2 (IN), TLS handshake, Certificate (11):
* TLSv1.2 (IN), TLS handshake, Server key exchange (12):
* TLSv1.2 (IN), TLS handshake, Server finished (14):
* TLSv1.2 (OUT), TLS handshake, Client key exchange (16):
* TLSv1.2 (OUT), TLS change cipher, Change cipher spec (1):
* TLSv1.2 (OUT), TLS handshake, Finished (20):
* TLSv1.2 (IN), TLS handshake, Finished (20):
* SSL connection using TLSv1.2 / ECDHE-RSA-AES128-GCM-SHA256
* ALPN, server accepted to use h2
```
