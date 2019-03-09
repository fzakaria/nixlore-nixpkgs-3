From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: Use nativeBuildInputs to specify binary build dependencies.
Date: Sat, 09 Mar 2019 20:00:25 +0000
Message-ID: <56991.c471216849@nixpkgs.nixlore.dev>
In-Reply-To: <56991@nixpkgs.nixlore.dev>
References: <56991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56991#issuecomment-471216849
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sveitser [This is the nix-file that I use](https://gist.github.com/dnaq/366c43fc649ab495549db241ed5bb19b). It builds correctly, but for some reason the test-suite doesn't find cuda. It seems to work though.

I haven't sent a pull-request, since I don't really know why it works. It seems like if cuda/cudnn aren't in `nativeBuildInputs` then pytorchs build system builds everything without cuda support, but if cuda/cudnn aren't in propagatedBuildInputs, then pytorch can't load cuda/cudnn at runtime.
