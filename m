From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: prevent impure use of system Python
Date: Tue, 09 Jul 2019 21:38:26 +0000
Message-ID: <64262.r259773896@nixpkgs.nixlore.dev>
In-Reply-To: <64262@nixpkgs.nixlore.dev>
References: <64262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64262#pullrequestreview-259773896
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the actual change looks good, I'm not 100% sure if we actually need to patch the PATH variables after fixing the paths in the CMake files. May I ask if you built with or without a sandbox enabled?

After skimming through the sources of the weechat plugin structure I *think* that weechat is actually compiled against the interpreter's C APIs (at least Python, TCL and Ruby invoke their C API), however I'm not that experienced with those, so it's still possible that somehow e.g. the system-wide python is used and I missed something.
