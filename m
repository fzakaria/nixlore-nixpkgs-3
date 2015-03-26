From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg doesn't build on Darwin
Date: Thu, 26 Mar 2015 22:11:27 +0000
Message-ID: <7013.c86736105@nixpkgs.nixlore.dev>
In-Reply-To: <7013@nixpkgs.nixlore.dev>
References: <7013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7013#issuecomment-86736105
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't have anyway to test for darwin so there was no guarantee it would work as is, but I definitely want to make sure that it does work.

As mentioned by @spwhitt the proper solution for SDL at least is to fix SDL to support darwin.  Beyond SDL however I am almost certain there will be more dependencies that won't build on darwin, but they shouldn't cause build failures.  Normally if a dependency isn't available for a given platform (not supported or just fails to build) it will return null and disable the features that depend on it.  In the case with SDL it is probably returning null, but because there is an assert that requires it for ffplay which is enable by default it fails.  Over all there should be very few changes if any need in ffmpeg directly for cross platform support.  Most changes to get ffmpeg to build are need in ffmpeg's dependencies.

In the meantime overriding ffplay and disabling it may be enough to get ffmpeg to build on darwin.

As for the null switching, it should if the dependency is not available return null and disable the feature.  You can also override any given dependency to be null (same as overriding true to false) which will disable any features that depend on the dependency.  This is very similar to the method of having a variable to enable or disable an optional dependency (e.g. `variable ? true, dependency ? null`).  However the variable is unnecessary when the dependency is enabled by default and only adds complexity.
