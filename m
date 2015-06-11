From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Update versions
Date: Thu, 11 Jun 2015 10:57:03 +0000
Message-ID: <7402.c111084524@nixpkgs.nixlore.dev>
In-Reply-To: <7402@nixpkgs.nixlore.dev>
References: <7402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7402#issuecomment-111084524
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made some progress on getting updated versions to build. Commit in my repo: https://github.com/ambrop72/nixpkgs/commit/e2bd4f1879a0b6db7e1e1915344e5f676a178ab0. I'm currently building the stable version and it's at [6402/16605].

Changes:
- Update sources.
- Use gyp package not gyp_svn1977.
- Remove icu from buildInputs, since this causes a build error due to inferference with use_system_icu=false.
- Remove the hack that inserts the absolute path into gyp files, and pass `--depth .` to gyp. This resolves the `third_party/angle` gyp error.
- Do a normal copy of the source code not a symlink copy. This resolves some link error where the symlinks interfere with relative paths (seems like because gyp resolves symlinks first). Note, this used to be worked around with the absolute path insertion hack.
- I also changed the bucketURL in update.nix to https.
