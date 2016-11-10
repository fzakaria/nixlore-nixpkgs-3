From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MAR1D: init at 0.2.0
Date: Thu, 10 Nov 2016 22:29:23 +0000
Message-ID: <20317.c259826839@nixpkgs.nixlore.dev>
In-Reply-To: <20317@nixpkgs.nixlore.dev>
References: <20317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20317#issuecomment-259826839
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Radvendii Thanks. I've been working on the CMake and I made some progress but not done yet. I replaced the manual build steps steps with the following:

``` nix
  preConfigure = ''
    cd src
    echo 'install(TARGETS MAR1D DESTINATION bin)' >> CMakeLists.txt
  '';
```

Which mostly works and gets a binary installed but the binary doesn't run (it can't find the resources). So you'll have to look into it. It appears as though upstream doesn't actually provide any install information in their CMake config so it is probably worth trying to push that upstream and then you won't require any more hackery in nixpkgs (except the cd which is fine).

I'm going to step out now, hopefully you can look into it and git it fixed.
