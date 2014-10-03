From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: Update from 2.8.12.2 to 3.0.2
Date: Fri, 03 Oct 2014 11:37:32 +0000
Message-ID: <4363.c57783277@nixpkgs.nixlore.dev>
In-Reply-To: <4363@nixpkgs.nixlore.dev>
References: <4363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4363#issuecomment-57783277
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor
One of the CMake advantages is to offer a pretty good backward compatibility.

See http://www.cmake.org/Wiki/CMake/Policies as an example of how seriously they consider it.

After reading the release notes (http://www.cmake.org/cmake/help/v3.0/release/3.0.0.html), I can confirm you that the 3.0.X series should act like this:
- Code written for CMake versions prior to 2.4 (released in 2006) is no more supported.
- Code written for CMake versions between 2.4 and 3.0.1 (both included) may receive warnings when using deprecated features. However, CMake will respect the minimal version specified at the top of each CMakeLists and act like previous versions.

@all
Considering the CMake policies on backward compatibility, do you still prefer to keep the 2.X version in nixpkgs?

Also, as the Travis build keeps failing for reasons which are obscure to me, I am going to build the full-list of CMake dependencies by myself...
This will give us a more detailed overview of the fallouts of this PR.
Does anybody have a lighter alternative than doing the build on my own machine?
