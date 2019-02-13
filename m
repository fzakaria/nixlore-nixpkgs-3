From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating deis to teamhephy's fork
Date: Wed, 13 Feb 2019 21:48:37 +0000
Message-ID: <55709.c463387766@nixpkgs.nixlore.dev>
In-Reply-To: <55709@nixpkgs.nixlore.dev>
References: <55709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55709#issuecomment-463387766
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, this is the overlay that I'm currently using to get what I want. This can / should become a package in nixpkgs, but I'd like to know if it would be alright to overwrite the existing nixpkgs/pkgs/development/tools/deis/default.nix or if I should submit it as a new package. 

~/.config/nixpkgs/overlays/workflow-cli.nix
```
self: super:
with super;
{
  workflow-cli = buildGoPackage rec {
    name = "workflow-cli-${version}";
    version = "2.20.1";
    rev = "v${version}";

    goPackagePath = "github.com/teamhephy/workflow-cli";

    src = fetchFromGitHub {
      inherit rev;
      owner = "teamhephy";
      repo = "workflow-cli";
      sha256 = "0mq6q45vwksajmpk7mk1swx8pfhbz6rrnhdjmf225qxjyi47d29s";
    };

    # Override the build phase (to set buildFlags):
    buildPhase = ''
      runHook preBuild
      runHook renameImports
      cd go/src/${goPackagePath}
      go install -a -installsuffix cgo -ldflags="-X ${goPackagePath}/version.Version=${version}"
      runHook postBuild
    '';

    postInstall = ''
      mv $bin/bin/workflow-cli $bin/bin/deis
    '';

    goDeps = /home/alexj/Documents/Golang/src/github.com/teamhephy/workflow-cli/deps.nix;

    meta = with stdenv.lib; {
      homepage = https://teamhephy.info;
      description = "A command line utility used to interact with the Deis open source PaaS.";
      license = licenses.mit;
      platforms = platforms.linux;
      #maintainers = with maintainers; [
      #  WhittlesJr
      #];
    };
  };
}
```
