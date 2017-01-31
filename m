From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Attempted to add KMix for KDE 5
Date: Tue, 31 Jan 2017 16:11:02 +0000
Message-ID: <22307.c276408057@nixpkgs.nixlore.dev>
In-Reply-To: <22307@nixpkgs.nixlore.dev>
References: <22307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22307#issuecomment-276408057
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kmix will by default try to build a kde4 version. If you have a look at ```CMakeLists.txt``` in the source distribution, you will see that you need to pass ```-DKMIX_KF5_BUILD=1``` to ```cmake``` to have it build the KF5 version.

So you need to add this in after ```propagatedBuildInputs```:

``` nix
cmakeFlags = [
  "-DKMIX_KF5_BUILD=1"
];
```

You have also carried over all the dependencies of whatever you used as the skeleton, so before a PR would be ready to go you need to go through them and weed out the ones that are not needed.

With the cmakeflags part added in, cmake will tell you about the required and optional dependencies when it runs, so you can start with that.

Please also add yourself in as maintainer (assuming you are willing to take that on) and it also looks like the license is wrong.

Just shout if it you hit problems!
