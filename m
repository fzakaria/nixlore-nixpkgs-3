From: "Quarub" <Quarub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octave cannot read image (imread)
Date: Sat, 02 Feb 2019 13:11:30 +0000
Message-ID: <54929.c459964064@nixpkgs.nixlore.dev>
In-Reply-To: <54929@nixpkgs.nixlore.dev>
References: <54929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54929#issuecomment-459964064
X-GitHub-Login: Quarub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also experiencing this problem.
One of the first results searching for the error message was that probably graphicsmagick is missing and that [this should be reported during the build.](https://savannah.gnu.org/bugs/?45569)
Indeed, searching for `GraphicsMagick` in `nix log nixpkgs.octave` yields
`configure: WARNING: GraphicsMagick++ library not found.  The imread, imwrite, and imfinfo functions for reading and writing image files will not be fully functional.`
Looking at the `default.nix` of octave shows that [`graphicsmagick` is in the `buildnputs`](https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/pkgs/development/interpreters/octave/default.nix#L29).
Running `nix-shell '<nixpkgs>' -A octave` and inside the nix-shell `echo $buildInputs | grep magick` prints nothing. Where did `graphicsmagick` go?
