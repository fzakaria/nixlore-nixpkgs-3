From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake can't find gdkconfig.h and glibconfig.h
Date: Wed, 16 Oct 2019 12:04:22 +0000
Message-ID: <71091.c542667203@nixpkgs.nixlore.dev>
In-Reply-To: <71091@nixpkgs.nixlore.dev>
References: <71091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71091#issuecomment-542667203
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vvs- fixing `FindGTK2` in cmake would surely remove a lot of these usages.

I quickly skimmed cmake, seems these hardcoded paths are in `Modules/FindGTK2.cmake`. We can't hardcode gtk paths in there, as this would pull in a runtime dependency on gtk.

What we could do, would be replacing these calls by some `find_package(PkgConfig REQUIRED)` and `pkg_check_modules(…)` calls - but as @jtojnar mentioned, it probably isn't that pleasant to work through this…
