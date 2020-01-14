From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cut-the-crap: init at 1.0.0
Date: Tue, 14 Jan 2020 00:31:24 +0000
Message-ID: <75794.c573940997@nixpkgs.nixlore.dev>
In-Reply-To: <75794@nixpkgs.nixlore.dev>
References: <75794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75794#issuecomment-573940997
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jappeace Thanks!

Next time the hackage packages are updated on the `haskell-updates` branch, you should be able to see `cut-the-crap`.  You'll be able to try to build it with a command like `nix-build -A haskellPackages.cut-the-crap`.

> It still needs ffmpeg as a runtime dependency, how does one add that?

You should be able to add that with a wrapper script.  Here's an example:

https://github.com/NixOS/nixpkgs/blob/a8144b1ad33547cfdc31a903f8f7c0c658d78216/pkgs/development/haskell-modules/configuration-nix.nix#L585-L593

For cut-the-crap, it might look something like this:

```nix
  cut-the-crap =
    let path = stdenv.lib.makeBinPath [ ffmpeg ];
    in overrideCabal (addBuildTool super.cut-the-crap makeWrapper) (_drv: {
      postInstall = ''
        wrapProgram $out/bin/cut-the-crap \
          --prefix PATH : "${path}"
      '';
    });
