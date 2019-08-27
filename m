From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pre-commit: 1.18.1 -> 1.18.2
Date: Tue, 27 Aug 2019 17:23:47 +0000
Message-ID: <67509.c525401255@nixpkgs.nixlore.dev>
In-Reply-To: <67509@nixpkgs.nixlore.dev>
References: <67509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67509#issuecomment-525401255
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, that's what i realized was happening, by default nix-review drops you into a nix-shell and my PYTHONPATH was inheriting ALL of the python packages.

I still think it would be nice to have a "isolated" python wrapping process which will insulate a given python application from receiving PYTHONPATH (such as unsetting it before the wrapper calls into the python application).
