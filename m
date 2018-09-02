From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Sun, 02 Sep 2018 02:11:01 +0000
Message-ID: <43680.c417899819@nixpkgs.nixlore.dev>
In-Reply-To: <43680@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#issuecomment-417899819
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, just dropping `-xm` seems to do the trick... Though it compiles I don't really know what it is I compiled and how to run it 😃.

I have confirmed that your added file does (seemingly) fix an issue. This was used to verify:

```
 $ mkdir -p tmp
 $ cd tmp
 $ dotnet new etoapp -sln -m xaml
 $ dotnet restore
 $ msbuild
```

With and without the added line to generic-cmake.

* * *

EDIT: How was the fix decided upon? Was this a recommendation from some other issue? (I'd like to keep a trail leading to an upstream issue, if there is one.)
