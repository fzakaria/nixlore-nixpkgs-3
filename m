From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Search path fixes
Date: Wed, 13 Apr 2016 14:04:52 +0000
Message-ID: <14658.c209460394@nixpkgs.nixlore.dev>
In-Reply-To: <14658@nixpkgs.nixlore.dev>
References: <14658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14658#issuecomment-209460394
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing to note that for a `drv` with `outputs = [ "out" "bin" ]` these identities hold: `drv == drv.out == drv.bin.out == drv.out.out` etc. 

This has the consequence that if you expect e.g. `makeSearchPathOutputs "bin" ["bin"] [ pkgs.SDL.dev ]` resolve to a directory that contains `sdl-config`, nope!
