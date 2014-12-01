From: "christopherpoole" <christopherpoole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add mayavi Python package and its dependencies.
Date: Mon, 01 Dec 2014 22:20:23 +0000
Message-ID: <4430.c65145370@nixpkgs.nixlore.dev>
In-Reply-To: <4430@nixpkgs.nixlore.dev>
References: <4430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4430#issuecomment-65145370
X-GitHub-Login: christopherpoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setuphooks are required for the VTK build if you want shared libraries, which are in turn required for the Python bindings. Specifically, during the build of VTK, some binaries (linked to VTK shared objects) are called immediately after compilation. Without the setuphooks defining some paths, calling these binaries can't be performed, causing the build to fail.
