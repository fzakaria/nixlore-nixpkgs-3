From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripgrep-all: add missing dependencies
Date: Wed, 18 Dec 2019 23:59:08 +0000
Message-ID: <75874.c567266876@nixpkgs.nixlore.dev>
In-Reply-To: <75874@nixpkgs.nixlore.dev>
References: <75874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75874#issuecomment-567266876
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's correct. This change makes tesseract and imagemagick required dependencies.

I noticed that the Rust development environment is quite large (~500 MB download) and that the Rust dependencies are built in a temporary environment, meaning they are not cached in the Nix store. Thus I think using only optional parameters for tesseract and imagemagick would cause the user to have to download the Rust dev environment and built all of the dependencies; It takes a while ;)

One approach is to have a separate package, and another is to follow in the footsteps of, say, the firefox package, and provide an unwrapped version of the package. That way, the bulk of the work would be done by Hydra and users would only end up installing a wrapper, which would build quickly by comparison.

Either way, when tesseract and imagemagick are excluded, the `installCheckPhase` I added needs to be disabled.
