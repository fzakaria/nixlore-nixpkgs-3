From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: (48) An unknown option was passed in to libcurl
Date: Fri, 04 May 2018 12:22:03 +0000
Message-ID: <39949.c386584677@nixpkgs.nixlore.dev>
In-Reply-To: <39949@nixpkgs.nixlore.dev>
References: <39949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39949#issuecomment-386584677
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unabridged part of the ltrace:
```
[pid 17448] getenv("CURL_HOME")                  = nil
[pid 17448] getenv("HOME")                       = "/home/deepfire"
[pid 17448] strdup("/home/deepfire")             = 0x210ef60
[pid 17448] curl_maprintf(0x41a01e, 0x210ef60, 0x414c5b, 0x65726966706565) = 0x20ea230
[pid 17448] curl_easy_setopt(0x2105340, 0x27c7, 0x20ea230, 0) = 0
[pid 17448] free(0)                              = <void>
[pid 17448] curl_free(0x20ea230, 0x20ea230, 32, 0) = 1
[pid 17448] free(0x210ef60)                      = <void>
[pid 17448] strcmp("CURLOPT_CRLF", "CURLOPT_SSL_VERIFYPEER") = -16
[pid 17448] strcmp("CURLOPT_CRLF", "CURLOPT_SSL_VERIFYHOST") = -16
[pid 17448] strcmp("CURLOPT_CRLF", "CURLOPT_SSL_ENABLE_NPN") = -16
[pid 17448] strcmp("CURLOPT_CRLF", "CURLOPT_SSL_ENABLE_ALPN") = -16
[pid 17448] strcmp("CURLOPT_CRLF", "CURLOPT_TCP_NODELAY") = -17
[pid 17448] strcmp("CURLOPT_CRLF", "CURLOPT_PROXY_SSL_VERIFYPEER") = -13
[pid 17448] strcmp("CURLOPT_CRLF", "CURLOPT_PROXY_SSL_VERIFYHOST") = -13
[pid 17448] strcmp("CURLOPT_CRLF", "CURLOPT_SOCKS5_AUTH") = -16
[pid 17448] curl_msnprintf(0x7fffaa438bf0, 256, 0x41af74, 0) = 2
[pid 17448] curl_easy_setopt(0x2105340, 27, 0, 0) = 0
[pid 17448] free(0)                              = <void>
[pid 17448] curl_easy_setopt(0x2105340, 0x272c, 0, 0x272c) = 0
[pid 17448] curl_easy_setopt(0x2105340, 0x2737, 0, 0x2737) = 0
[pid 17448] curl_easy_setopt(0x2105340, 0x276d, 0, 0x276d) = 0
[pid 17448] strcmp("CURLOPT_COOKIESESSION", "CURLOPT_SSL_VERIFYPEER") = -16
[pid 17448] strcmp("CURLOPT_COOKIESESSION", "CURLOPT_SSL_VERIFYHOST") = -16
[pid 17448] strcmp("CURLOPT_COOKIESESSION", "CURLOPT_SSL_ENABLE_NPN") = -16
[pid 17448] strcmp("CURLOPT_COOKIESESSION", "CURLOPT_SSL_ENABLE_ALPN") = -16
[pid 17448] strcmp("CURLOPT_COOKIESESSION", "CURLOPT_TCP_NODELAY") = -17
[pid 17448] strcmp("CURLOPT_COOKIESESSION", "CURLOPT_PROXY_SSL_VERIFYPEER") = -13
[pid 17448] strcmp("CURLOPT_COOKIESESSION", "CURLOPT_PROXY_SSL_VERIFYHOST") = -13
[pid 17448] strcmp("CURLOPT_COOKIESESSION", "CURLOPT_SOCKS5_AUTH") = -16
[pid 17448] curl_msnprintf(0x7fffaa438bf0, 256, 0x41af74, 0) = 2
[pid 17448] curl_easy_setopt(0x2105340, 96, 0, 0) = 0
[pid 17448] free(0)                              = <void>
[pid 17448] curl_easy_setopt(0x2105340, 33, 0, 33) = 0
[pid 17448] curl_msnprintf(0x7fffaa438bf0, 256, 0x41af79, 0) = 13
[pid 17448] curl_easy_setopt(0x2105340, 0x763e, 0, 0) = 48
[pid 17448] free(0)                              = <void>
[pid 17448] curl_easy_strerror(48, 0xffffffff, 0, 0x7fffaa438fe0) = 0x7ff0222843f0
[pid 17448] curl_mfprintf(0x7ff0217304e0, 0x41a72a, 48, 0x7ff0222843f0curl: (48) An unknown option was passed in to libcurl
) = 54
```
