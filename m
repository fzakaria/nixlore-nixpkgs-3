From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libpulseaudio questions
Date: Fri, 06 Jan 2017 06:39:31 +0000
Message-ID: <21701.c270842350@nixpkgs.nixlore.dev>
In-Reply-To: <21701@nixpkgs.nixlore.dev>
References: <21701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21701#issuecomment-270842350
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to use a package like this as a dependency I highly recommend looking at how nix-shell works instead of installing dependencies in your user environment.
Building the project inside `nix-shell -p pulseaudio.dev` might be enough to make it find the dependency
