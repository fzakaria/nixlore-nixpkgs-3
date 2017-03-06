From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services definitions on OS X
Date: Mon, 06 Mar 2017 08:38:11 +0000
Message-ID: <21252.c284333628@nixpkgs.nixlore.dev>
In-Reply-To: <21252@nixpkgs.nixlore.dev>
References: <21252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21252#issuecomment-284333628
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Way months back, when i was doing my first baby steps with nixpkgs, i tried to create a PR for a new output type called "plist" to adress this issue. My assumptions were:
- A lot of projects deliver in the first place sane default plists, so use them.
- Make the usage of a plist an optional part of the derivation outputs,
   e.g. `outputs = ["lib", "dev"] ++ stdenv.lib.optional (stdenv.isDarwin) ["plist"];`
- If the default plist needed modifications, we could use an extra attribute `plist =''...'';`
- Make ouput type and attr plist only available in the stenv.darwin.
- Print out instructions for `launchctl load /nix/store/long-hash-name-version-plist/org.company.name.plist` for the user after installPhase.

However, i failed to produce the PR at that time, because of lack of knowledge of the internals of stdenv.darwin. I got lost in the recursion of `stageFun` calls at that time, when i tried to inject just a custom `build-plist.sh`  to extend the `defaultNativeBuildInputs` of the initial `stdenv/generic/default.nix`.

In summary, this just an abstraction of the approach currently found in packages like xquatz, that produce plist files in the derivation's attrset and reference to the contents during the phases.
