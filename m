From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake can't find gdkconfig.h and glibconfig.h
Date: Sun, 13 Oct 2019 22:36:27 +0000
Message-ID: <71091.c541466407@nixpkgs.nixlore.dev>
In-Reply-To: <71091@nixpkgs.nixlore.dev>
References: <71091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71091#issuecomment-541466407
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, CMake modules are often written in the least portable way possible, usually hard-coding paths like this:

https://github.com/Kitware/CMake/blob/25eef45f16aa2046071d847d93314f3b843c870d/Modules/FindGTK2.cmake#L292-L317

IMHO, the best approach would be rewriting the module to find the appropriate paths using `pkg-config`, which would probably also be upstreamable. Maybe open an issue [upstream](https://gitlab.kitware.com/cmake/cmake/issues).
