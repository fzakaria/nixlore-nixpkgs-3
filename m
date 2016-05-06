From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake docs not installed
Date: Fri, 06 May 2016 20:55:39 +0000
Message-ID: <15184.c217556293@nixpkgs.nixlore.dev>
In-Reply-To: <15184@nixpkgs.nixlore.dev>
References: <15184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15184#issuecomment-217556293
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems cmake has a single CMAKE_ROOT (or GetCMakeRoot) inside of which it expects to find the folders Modules and Help, but those are separated by multiple outputs. Hardcoding the documentation part to use $doc seems to work:
`substituteInPlace ./Source/cmDocumentation.cxx --replace "cmSystemTools::GetCMakeRoot()" "std::string(\"$doc/share/cmake-${majorVersion}\")"`
Someone who knows c++ could please tell if this is correct and not a memory leak or something?

edit: presumably fixed by removing multiple outputs: https://github.com/NixOS/nixpkgs/commit/b70d728ed78021b63f11b167c169188d7c8dea73
