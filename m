From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 0.12.25 -> 0.13.4
Date: Sat, 28 May 2016 22:06:04 +0000
Message-ID: <15730.c222331819@nixpkgs.nixlore.dev>
In-Reply-To: <15730@nixpkgs.nixlore.dev>
References: <15730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15730#issuecomment-222331819
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee: I'm not sure how useful those utilities are either, but I don't want to needlessly regress on functionality here; if someone thinks those utilities are noise and should be removed/optional, they can make another ticket. I added the "all" argument to the build script invocation and changed the install phase to copy "bin/*", and now I'm getting everything you listed in my output.

@fpletz: I added a -version flag to the build script invocation which sets the version. I didn't test it in the web GUI but "syncthing --version" shows me the correct version so we ought to be all set there.
