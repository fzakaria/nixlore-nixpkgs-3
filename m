From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.47.1 -> 7.50.0
Date: Sun, 31 Jul 2016 12:44:06 +0000
Message-ID: <17152.c236427995@nixpkgs.nixlore.dev>
In-Reply-To: <17152@nixpkgs.nixlore.dev>
References: <17152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17152#issuecomment-236427995
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aycanirican pointed out in https://github.com/NixOS/nixpkgs/commit/fa03b541b2e6cd62761f1e9778654de99b0d4ec6#commitcomment-18462996 that this broke `aws-sdk-cpp`.

```
/tmp/nix-build-aws-sdk-cpp-0.13.11.drv-0/aws-sdk-cpp-0.13.11-src/aws-cpp-sdk-core/source/http/curl/CurlHandleContainer.cpp:123:5: error: invalid conversion from 'void*' to 'CURL* {aka Curl_easy*}' [-fpermissive]
     curl_easy_setopt(handle, CURLOPT_NOSIGNAL, 1L);
     ^
In file included from /nix/store/idqyp6skbp1mp3w8xz3babcndcsnn6ax-curl-7.50.0-dev/include/curl/curl.h:2420:0,
```

Bumping the version of `aws-sdk-cpp` does not fix the issue.

Choices are either to revert to to create a parallel version of curl just for `aws-sdk-cpp` until they bump. 

Thoughts?
