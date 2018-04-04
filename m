From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3b: fix build inputs and library/binary paths
Date: Wed, 04 Apr 2018 16:21:05 +0000
Message-ID: <38437.c378659972@nixpkgs.nixlore.dev>
In-Reply-To: <38437@nixpkgs.nixlore.dev>
References: <38437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38437#issuecomment-378659972
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`propagedBuildInputs` will not work for anything but propagating build input from from package to a different one. Sometimes it make things work by accident if a `nix-shell` is used, which also downloads `propagatedBuildInputs`. However it seems not the case that `k3b` is a dependency for anything, therefore all libraries should be moved to `buildInputs` and everything that is a runtime dependency and is not linked should be added to environment variables such as PATH/LD_LIBRARY_PATH (depending if it is a library or command line tool).
