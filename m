From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Make mariadb conform to multiple-outputs
Date: Thu, 25 Jun 2015 16:35:45 +0000
Message-ID: <8494.c115316384@nixpkgs.nixlore.dev>
In-Reply-To: <8494@nixpkgs.nixlore.dev>
References: <8494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8494#issuecomment-115316384
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I think the whitelists are actually smaller as anything conforming to the gnu standard should have approximately the following outputs:
- dev: All of the headers and pkgconfig files as well as the occasional bin/*-config scripts which lists cflags and libs. This should propagate $lib.
- bin: All of the runnable binaries (/bin, /sbin, /libexec) but somestimes plugins / libraries only needed by the current package.
- lib: All of the libraries needed for linking to external applications
- data: Any data files which will be referenced by bin / dev / lib
- man: Manpages
- aux: Any other shared data / doc / info that doesn't need to be directly referenced by the application. Sample etc files can go here.

With the allowed references:
```
allowedReferences = {
  dev = [ "dev" "lib" "data" ];
  bin = [ "bin" "lib" "data" ];
  lib = [ "lib" "data" ];
  data = [ "data" ];
  man = [ ];
  aux = [ "bin" "dev" "lib" "data" ];
};
```
Then if we follow @vcunat suggestion of having dev be the first output, we could write our top-level as
`mariadb = (callPackage <mariadb> { }) // { outputs = [ "bin" "man" ]; }`
So that systemPackages and user environments install the binaries and man pages but callPackage picks up the dev derivation.
