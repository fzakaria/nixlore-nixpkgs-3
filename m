From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cadence doesn't see jack
Date: Sun, 05 Jan 2020 16:58:02 +0000
Message-ID: <55574.c570928971@nixpkgs.nixlore.dev>
In-Reply-To: <55574@nixpkgs.nixlore.dev>
References: <55574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55574#issuecomment-570928971
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A temporary workaround is to call cadence like the following, I don't remember what the correct way to deal with .so libraries and python is; `LD_LIBRARY_PATH=$(nix-build -E "(import <unstable> {}).libjack2" --no-out-link)/lib cadence`
