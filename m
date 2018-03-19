From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h5utils: init at 1.13.1
Date: Mon, 19 Mar 2018 21:42:40 +0000
Message-ID: <37092.c374390336@nixpkgs.nixlore.dev>
In-Reply-To: <37092@nixpkgs.nixlore.dev>
References: <37092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37092#issuecomment-374390336
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo The package author has made a 1.13.1 point release, so my previous build errors are now fixed.

I did run into another issue though: with the optional `octave` dependency, a plugin is built that is copied into the `octave` directory in the Nix store, which obviously is read-only. It doesn't look like plugins are supported by the octave derivation, so I've removed this optional dependency for now, unless you think there is a way to handle this gracefully?
