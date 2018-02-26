From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pyarrow
Date: Mon, 26 Feb 2018 09:53:28 +0000
Message-ID: <35589.c368446751@nixpkgs.nixlore.dev>
In-Reply-To: <35589@nixpkgs.nixlore.dev>
References: <35589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35589#issuecomment-368446751
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for review @dotlambda - will address and comment here when done.

@FRidh It's not documented explicitly - it's in their build files [1]. It's probably possible to patch it out but I haven't managed to do so.

[1]
https://github.com/apache/arrow/blob/master/cpp/CMakeLists.txt#L530

https://github.com/apache/arrow/blob/master/cpp/cmake_modules/FindLz4.cmake

(when setting e.g  
```    
"-DLZ4_HOME=${pkgs.lz4.dev}"
"-DLZ4_SHARED_LIB=${pkgs.lz4}/lib/liblz4.so"
``` 

you get errors like ```-- Could NOT find LZ4 (missing: LZ4_STATIC_LIB)```)
