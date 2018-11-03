From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: 1.13.0 -> 1.14.0
Date: Sat, 03 Nov 2018 07:20:10 +0000
Message-ID: <49638.c435566792@nixpkgs.nixlore.dev>
In-Reply-To: <49638@nixpkgs.nixlore.dev>
References: <49638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49638#issuecomment-435566792
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly enough, the bug also occurs when I recompile mupdf-1.13 on Mojave. So, apparently it is triggered by the newer SDK. If the Hydras still run <= macOS 10.13, the compiled mupdf 1.14 may actually work fine on Mojave as well.

Some additional observations:

* Apple deprecated OpenGL in Mojave: https://developer.apple.com/macos/whats-new/ (last section)
* mupdf does render when the window is resized.
* This problem [is not specific](https://stackoverflow.com/questions/53079732/opengl-black-screen-and-gamma-correction-after-update-to-macos-mojave-10-14) to mupdf. The workaround is [programmatically resizing](http://people.bath.ac.uk/abscjkw/ComputerPrograms/C++programs/OpenGL/MojaveOpenGL.cpp) the window.
