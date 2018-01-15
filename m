From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: init at v2.4.0
Date: Mon, 15 Jan 2018 09:40:31 +0000
Message-ID: <33853.c357630153@nixpkgs.nixlore.dev>
In-Reply-To: <33853@nixpkgs.nixlore.dev>
References: <33853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33853#issuecomment-357630153
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek I agree it's not documented... but there is a `default.nix` inside :)

Did you try to specify which subpackages you want to build? For instance:
```
buildGoPackage rec {
  name = "teleport-unstable-${version}";
  version = "2.4.0";

  goPackagePath = "github.com/gravitational/teleport";
  subPackages = [ "tool/tctl" ];
  # This repo has a private submodule "e" which fetchgit cannot handle
  # without failing. Using fetchurl instead on the latest tagged release.
  src = fetchurl {
    url = "https://github.com/gravitational/teleport/archive/v2.4.0.tar.gz";
    sha256 = "01qcr6vml3ias3gbkqjnb5fmc6ap1fd5mi52ygn3agafy63jb5rd";
  };
  goDeps = ./deps.nix;

  meta = {
    description = "A SSH CA management suite";
    homepage = "https://gravitational.com/teleport/";
    license = stdenv.lib.licenses.asl20;
    maintainers = [ stdenv.lib.maintainers.tomberek ];
    platforms = stdenv.lib.platforms.linux;
  };
}
```
