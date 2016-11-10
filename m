From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MAR1D: init at 0.2.0
Date: Thu, 10 Nov 2016 22:44:16 +0000
Message-ID: <20317.c259830089@nixpkgs.nixlore.dev>
In-Reply-To: <20317@nixpkgs.nixlore.dev>
References: <20317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20317#issuecomment-259830089
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a CMake expert either, but used it once upon a time. I got the resources installed into `$out/share/mar1d/resources` by adding the following lines to the bottom of the `CMakeLists.txt`

``` cmake
install(TARGETS MAR1D DESTINATION bin)
install(DIRECTORY ../resources DESTINATION share/mar1d)
```

That seems to get the files where they need to be but the program assumes that the resources are relative to the current working directory (`./resources/sounds/blockbreak.raw`). CMake provides an easy way to generate a header file that you can use to define a macro that you can use to build the right location into your program. I don't remember the details so you'll have to look that up yourself. Then you can replace `"./resources/%s"` in your source with `RESOURCES "resources/%s"`.
