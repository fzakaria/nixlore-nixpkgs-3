From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: fix modules
Date: Sat, 03 Feb 2018 19:08:59 +0000
Message-ID: <33069.c362845726@nixpkgs.nixlore.dev>
In-Reply-To: <33069@nixpkgs.nixlore.dev>
References: <33069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33069#issuecomment-362845726
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpickering yes, `lightyear.nix` sets `platforms`, but by inheriting from `idris.meta`, which is the one defined in `idris-wrapper.nix` and _doesn't_ have a `platforms` attribute, which is exactly what this PR fixes!
