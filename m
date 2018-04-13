From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: do not add /nix/store in the tar stream
Date: Fri, 13 Apr 2018 18:17:48 +0000
Message-ID: <34939.c381220092@nixpkgs.nixlore.dev>
In-Reply-To: <34939@nixpkgs.nixlore.dev>
References: <34939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34939#issuecomment-381220092
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just confirmed that this caused https://github.com/LnL7/nix-docker/issues/14#issuecomment-372858604 and the chmod workaround I used doesn't work with older versions of aufs.

Reverting these changes works everywhere https://github.com/LnL7/nix-docker/commit/aebee9130060411cee54116d55d49fa13ff2a71e.
