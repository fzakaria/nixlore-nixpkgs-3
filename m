From: "exFalso" <exFalso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/rust: Add target option
Date: Thu, 24 Oct 2019 21:42:21 +0000
Message-ID: <71899.c546115379@nixpkgs.nixlore.dev>
In-Reply-To: <71899@nixpkgs.nixlore.dev>
References: <71899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71899#issuecomment-546115379
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use an overridden nightly rust, i.e.
```nix
  mozillaOverlay = nixpkgs.fetchFromGitHub {
    owner = "mozilla";
    repo = "nixpkgs-mozilla";
    rev = "b52a8b7de89b1fac49302cbaffd4caed4551515f";
    sha256 = "1np4fmcrg6kwlmairyacvhprqixrk7x9h89k813safnlgbgqwrqb";
  };
  rustOverlay = import "${mozillaOverlay.out}/rust-overlay.nix" nixpkgs.pkgs nixpkgs.pkgs;
  rustNightly = rustOverlay.rustChannelOf {
      sha256 = "1siwx5k3jk637zf16ygmx2wxkm26wdkgl6bqh35f7j0cnfhlpz58";
      date = "2019-09-27";
      channel = "nightly";
  };
  rustSgx = rustNightly.rust.override {
    targets = [ "x86_64-fortanix-unknown-sgx" ];
  };
```

then 

```nix
pkgs.rustPlatform.buildRustPackage {
  .. bla bla ..
  target = "x86_64-fortanix-unknown-sgx";
}
```
