From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape 0.92.3 failing to build an Darwin with "Argument list too long"
Date: Mon, 23 Apr 2018 23:21:52 +0000
Message-ID: <39175.c383753037@nixpkgs.nixlore.dev>
In-Reply-To: <39175@nixpkgs.nixlore.dev>
References: <39175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39175#issuecomment-383753037
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I've now added inkscape to the nixpkgs-unstable release in cf758a5aa4f089f86e82bf6224864fc63cb3d08e. Hopefully this will get us better UI support on Darwin.

It looks like this is caused by just having a huge number of flags passed into the cc-wrapper (hardening has added lots of these). I don't know of a good solution. The one thing I've found to try is passing this to cmake:

```
-DCMAKE_CXX_USE_RESPONSE_FILE_FOR_OBJECTS=ON
```

Don't have time to try it now - but it might fix the issue at least with Inkscape (of course not for non CXX stuff though).
