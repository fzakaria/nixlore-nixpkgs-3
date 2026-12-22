From: "mtzanidakis" <mtzanidakis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weavon: init at 0.3.3
Date: Tue, 22 Dec 2026 13:03:18 +0000
Message-ID: <602159.c7951927463@nixpkgs.nixlore.dev>
In-Reply-To: <602159@nixpkgs.nixlore.dev>
References: <602159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602159#issuecomment-7951927463
X-GitHub-Login: mtzanidakis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222130318.tLsTr_vKf0d3SQaFuGoV3A4WecYCV0NN3ywxnt0iD9A@z>

Version 0.3.2, released on 22 December, fixes the sandbox problems behind the two skipped tests.

I ran all the `weavon-cli` tests in the Nix sandbox on x86_64-linux: 1579 passed, 0 failed, 3 ignored (marked as ignored upstream).

To run all the tests, `--lib`, `--bins` and the whole `checkFlags` go away, and the following goes in:

```nix
version = "0.3.2";
# src
hash = "sha256-cuIw0bOMxrKeVCtTofP2co7o8T6DXD0bmcl1qQJH+dI=";
cargoHash = "sha256-O6f326+AtD8Shq3h+yzK8xBOXRJhdbJkUIkylfBxOxM=";

cargoTestFlags = finalAttrs.cargoBuildFlags;

nativeCheckInputs = [
  bashInteractive
  curl
  gitMinimal
  perl
  python3
  rustc.llvmPackages.lld
];

# The conformance tests run each case through the sh of the PATH with
# LC_ALL=en_US.UTF-8. Bash warns on stderr that the sandbox lacks this
# locale, which fails every case. /bin/sh does not.
preCheck = ''
  mkdir "$TMPDIR/sh"
  ln -s /bin/sh "$TMPDIR/sh/sh"
  export PATH="$TMPDIR/sh:$PATH"
'';
```

AI disclosure: the code and the test runs were done with Claude Code, which also translated this comment from my Greek text.
