From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix on Darwin
Date: Tue, 14 Nov 2017 21:56:49 +0000
Message-ID: <31637.c344412493@nixpkgs.nixlore.dev>
In-Reply-To: <31637@nixpkgs.nixlore.dev>
References: <31637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31637#issuecomment-344412493
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue is how the platform_apple.cmake was originally done. It doesn't use any of the find_package stuff you usually see in cmake files and instead just hardcodes all of the paths. Apparently not many people build Blender on MacOS from source so it's very hacky.

https://github.com/dfelinto/blender/blob/master/build_files/cmake/platform/platform_apple.cmake

I'll see if we can force Blender to use "platform_unix.cmake" which is written much better (but might be incompatible with MacOS).
