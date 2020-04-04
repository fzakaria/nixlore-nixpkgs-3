From: "ldeck" <ldeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add support for darwin to jetbrains jdk
Date: Sat, 04 Apr 2020 18:06:53 +0000
Message-ID: <84263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84263
X-GitHub-Login: ldeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The jetbrains jdk from nix blocks installation of jetbrains editors on darwin.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -i idea-community idea-ultimate

**Expected behavior**
Success

**Related Issues**
See #56549 — Java: multiple variations to install zulu on darwin and linux

**Additional context**
The jetbrains editors support darwin, but won’t install out of the box because the jbrsdk in nixpkgs (i.e., jetbrains jdk) currently only supports linux.

The jetbrains runtime is, however, [available for darwin](https://confluence.jetbrains.com/display/JBR/JetBrains+Runtime).

The jetbrains jdk from nixpkgs overrides openjdk11 at this time. Neither currently support darwin. Both are publicly available for darwin.

Using an overlay like the following installation of jetbrains editors succeeds.

```nix
self: super:
{
  jetbrains = super.jetbrains // {
    jdk = super.stdenv.mkDerivation rec {
      pname = "jetbrainsjdk";
      version = "702.1";
      darwinVersion = "11_0_6-osx-x64-b${version}";

      src = super.fetchurl {
	url = "https://bintray.com/jetbrains/intellij-jbr/download_file?file_path=jbrsdk-${darwinVersion}.tar.gz";
	sha256 = "1ra33mp71awhmzf735dq7hxmx9gffsqj9cdp51k5xdmnmb66g12s";
      };

      nativeBuildInputs = [ super.file ];
      unpackCmd = "mkdir jdk; pushd jdk; tar -xzf $src; popd";
      installPhase = ''
	cd ..;
	mv $sourceRoot/jbrsdk $out;
      '';

      passthru.home = "${self.jetbrains.jdk}/Contents/Home";

      meta = with super.stdenv.lib; {
	description = "An OpenJDK fork to better support Jetbrains's products.";
	longDescription = ''
	  JetBrains Runtime is a runtime environment for running IntelliJ Platform
	  based products on Windows, Mac OS X, and Linux. JetBrains Runtime is
	  based on OpenJDK project with some modifications. These modifications
	  include: Subpixel Anti-Aliasing, enhanced font rendering on Linux, HiDPI
	  support, ligatures, some fixes for native crashes not presented in
	  official build, and other small enhancements.

	  JetBrains Runtime is not a certified build of OpenJDK. Please, use at
	  your own risk.
	'';
	homepage = "https://bintray.com/jetbrains/intellij-jdk/";
	documentation = "https://confluence.jetbrains.com/display/JBR/JetBrains+Runtime";
	license = licenses.gpl2;
	maintainers = with maintainers; [ edwtjo ];
	platforms = with platforms; [ "x86_64-linux" "x86_64-darwin" ];
      };
    };
  };
}
```

**Metadata**
```
% nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (1.46 MiB download, 7.88 MiB unpacked):
  /nix/store/035ypsc5cwpb0mxg3vis9q6lxp3wvjsl-bash-interactive-4.4-p23
  /nix/store/cgrsbqls5vxc91sm2nsk6j4lrmpx1cdb-bash-interactive-4.4-p23-man
  /nix/store/d53m2iyciyz9g1ya49awgf66gdkfrhci-readline-7.0p5
  /nix/store/f66c7p1j3hxmglcwqvsjghbafqxv7y5a-nix-info
  /nix/store/g9mldq38hm6yxigz90vswv2d57my794j-bash-interactive-4.4-p23-info
  /nix/store/ifb3hl9gpvcg429rlz5a6hx8plf92yww-bash-interactive-4.4-p23-doc
  /nix/store/rfynznfz5ckpvyrdxwhc4sm8q9sikqq8-bash-interactive-4.4-p23-dev
  /nix/store/vsykql6171j54wn2m2bqpjnygxp30dwi-DarwinTools-1
copying path '/nix/store/ifb3hl9gpvcg429rlz5a6hx8plf92yww-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/vsykql6171j54wn2m2bqpjnygxp30dwi-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/g9mldq38hm6yxigz90vswv2d57my794j-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/cgrsbqls5vxc91sm2nsk6j4lrmpx1cdb-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/f66c7p1j3hxmglcwqvsjghbafqxv7y5a-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/d53m2iyciyz9g1ya49awgf66gdkfrhci-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/035ypsc5cwpb0mxg3vis9q6lxp3wvjsl-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/rfynznfz5ckpvyrdxwhc4sm8q9sikqq8-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.4.0, macOS 10.15.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.3`
 - channels(ldeck): `"nixpkgs-20.09pre218717.05f0934825c"`
 - nixpkgs: `/Users/ldeck/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - jetbrains.clion
  - jetbrains.datagrip
  - jetbrains.goland
  - jetbrains.idea-community
  - jetbrains.idea-ultimate
  - jetbrains.jdk
  - jetbrains-mono
  - jetbrains.phpstorm
  - jetbrains.pycharm-community
  - jetbrains.pycharm-professional
  - jetbrains.rider
  - jetbrains.ruby-mine
  - jetbrains.webstorm
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84263
