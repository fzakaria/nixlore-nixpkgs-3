From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add awk as a default tool for Bazel shell commands.
Date: Thu, 22 Nov 2018 20:14:43 +0000
Message-ID: <50765.c441114078@nixpkgs.nixlore.dev>
In-Reply-To: <50765@nixpkgs.nixlore.dev>
References: <50765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50765#issuecomment-441114078
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robinp I mean neither. Bazel rule sets assume that a few small utilities will be available at known locations somewhere on the host (not in the source repo). Those small utilities can indeed be found on a NixOS system - just at different known locations. See the derivation for the Bazel package. It simply replaces `/bin/:/usr/bin` in one specific place with the equivalent on NixOS, restricted to just those few small utilities Bazel rules assume are not part of the source repo (e.g. `grep`, `sed`, `mkdir` etc).
