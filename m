From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent3: init at 3.0.1
Date: Wed, 25 Apr 2018 13:41:45 +0000
Message-ID: <39471.c384290653@nixpkgs.nixlore.dev>
In-Reply-To: <39471@nixpkgs.nixlore.dev>
References: <39471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39471#issuecomment-384290653
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if the package and src derivations were completely separate.

all-packages.nix
```nix
mkBuildkiteAgent = callPackage ../development/tools/continuous-integration/buildkite-agent/builder.nix {}; # this was generic.nix, getting all the build dependencies upfront
buildkite-agent2 = mkBuildkiteAgent {
  src = callPackage ../development/tools/continuous-integration/buildkite-agent/2.x-src.nix {};
};
```

2.x-src.nix:
```nix
{ fetchFromGitHub }:
let version = "2.6.10";
fetchFromGitHub {
   owner = "buildkite";
   repo = "agent";
   rev = "v${version}";
   sha256 = "07065hhhb418w5qlqnyiap45r59paysysbwz1l7dmaw3j4q8m8rg";
   # the src informs the builder
   meta = {
      inherit version;
      goPackagePath = "github.com/buildkite/agent";
      hasBootstrapScript = true;
   };
}
```

just a thought
