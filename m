From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsStatic: set BUILD_SHARED_LIBS=OFF for cmake
Date: Thu, 02 Jan 2020 17:45:43 +0000
Message-ID: <76659.c570284147@nixpkgs.nixlore.dev>
In-Reply-To: <76659@nixpkgs.nixlore.dev>
References: <76659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76659#issuecomment-570284147
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See @orivej comments on this:

```
CMake does not have BUILD_STATIC_LIBS option: its meaning is project-dependent and by default it's unset. I don't think we should disable it here.

My impression is that smaller (single library) projects indeed depend on BUILD_SHARED_LIBS to select between static and shared build, as the new variable dontDisableStatic implies, but the effect of BUILD_SHARED_LIBS on larger projects is completely different.
```

from https://github.com/NixOS/nixpkgs/pull/56391#discussion_r264198732

It may still be okay to just enable it in the static overlay though. The above PR was doing this for everything.
