From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 2.0.7 -> 2.2.0
Date: Tue, 27 Dec 2016 19:02:28 +0000
Message-ID: <21433.c269368038@nixpkgs.nixlore.dev>
In-Reply-To: <21433@nixpkgs.nixlore.dev>
References: <21433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21433#issuecomment-269368038
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell, the upstream change which originated this is https://github.com/darktable-org/darktable/commit/83c70b876af6484506901e6b381304ae0d073d3c, specifically, the addition of `set(CMAKE_INSTALL_RPATH ${RPATH_DT}/../${CMAKE_INSTALL_LIBDIR}/darktable)` at line 272. LebedevRI tells me that this isn't a build issue, it's that this commit fixes broken rpath handling, and that stripping rpath should fix it. However, my attempts at that with `chrpath -d` in `preInstall` or `preFixup` have not worked, nor my attempts at overriding CMake's configuration.
