From: "reltuk" <reltuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Fix gradle on Linux to find libstdc++.so.6 reference.
Date: Tue, 05 Apr 2016 14:35:54 +0000
Message-ID: <14454.c205835969@nixpkgs.nixlore.dev>
In-Reply-To: <14454@nixpkgs.nixlore.dev>
References: <14454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14454#issuecomment-205835969
X-GitHub-Login: reltuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure it just works, and I think that native dependencies in gradle plugins (other than this one) are pretty rare. But it sucks that gradle doesn't appropriately maintain the extracted native dependencies cache, so it's easy to get a bad version of `libnative-platform.so` in your `~/.gradle` directory. This is especially true because `./gradlew` is more popular in Gradle projects than building with the natively installed `gradle`, and every `./gradlew` is going to have a bad/broken `libnative-platform.so`, regardless of what we do here.

For what it's worth, as far as I can tell, https://github.com/Electrical-Age/ElectricalAge builds fine with the native gradle on master. At least the jar target:
```
cd $(mktemp -d)
cat <<EOF > default.nix
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "ElectricalAge";
  srcs = fetchFromGitHub {
    owner = "Electrical-Age";
    repo = "ElectricalAge";
    rev = "f00a76aab25b3bf235e831a8fda539af9733d5ce";
    sha256 = "05bx22q2xn9brdjbjiv9jv4agqx6ld855zxvpq7pzr8z98nj8azw";
  };
  buildPhase = ''
    gradle -g '.' jar
  '';
  installPhase = ''
    mkdir \$out
    cp build/libs/*.jar \$out/
  '';
  buildInputs = [ gradle ];
}
EOF
NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/1f72a2655a06a916256039931d0264dd3476c6da.tar.gz nix-build
```
(The above build won't work with sandboxes, of course, because it hits the internet.)

eI'll let other people more familiar with Nix{,OS,pkgs} weigh in on the usability and discoverability problems associated with gradle's bad caching of the extracted native dependency. It's possible that we have more work to do here, or maybe `LD_LIBRARY_PATH` is the only credible solution that avoids a ton of user confusion.
