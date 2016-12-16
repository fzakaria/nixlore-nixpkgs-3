From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vivaldi 1.6
Date: Fri, 16 Dec 2016 23:14:14 +0000
Message-ID: <21217.c267718966@nixpkgs.nixlore.dev>
In-Reply-To: <21217@nixpkgs.nixlore.dev>
References: <21217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21217#issuecomment-267718966
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into what seems to be the same issue as described here for chromium: https://github.com/NixOS/nixpkgs/issues/20741, which seemed to be fixed by adding `libxcb` to `buildInputs`.

(Beforehand, I got `vivaldi: error while loading shared libraries: libxcb.so.1: cannot open shared object file: No such file or directory` when trying to run it.)

Curiously, before the fix, `ldd` on `vivaldi-bin` showed `libxcb.so.1 => not found` as well as `libffmpeg.so => not found`; after the fix, the first of those went away, but the latter still remains, and the program starts as normal despite it! Is that anything to be concerned about?
