From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Sun, 02 Jun 2019 09:08:10 +0000
Message-ID: <62314.c498013405@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#issuecomment-498013405
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
a-except.adb:860:42: missing argument for parameter "S" in call to "Image_Integer" declared at s-imgint.ads:39
make[3]: *** [../../gcc-9.1.0/gcc/ada/gcc-interface/Make-lang.in:1033: ada/libgnat/a-except.o] Error 1
```
Looks like an Ada error in the source, possibly because `gnatboot` is version 4.1 which might be too old to compile version 9.1.
