From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: don't propagate breeze-icons dev output
Date: Thu, 24 Dec 2026 15:13:19 +0000
Message-ID: <605144.c8037467990@nixpkgs.nixlore.dev>
In-Reply-To: <605144@nixpkgs.nixlore.dev>
References: <605144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605144#issuecomment-8037467990
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224151319.KHaG2W57vLRj6Dmqc7-s5Hu43Uk2OX86-sXK1oAseXY@z>

Thanks for the clarification. I ran two experiments in a NixOS VM with `papirus-maia-icon-theme` installed.

First, I confirmed that this PR preserves the parent theme symlinks in Papirus and reproduces the reported closure size of 626.3 MiB.

Then I modified the Papirus Maia derivation to use:

```nix
buildInputs = [
  papirus-icon-theme
  hicolor-icon-theme
];
```

All six expected parent theme symlinks were created correctly, including those pointing to Breeze and Breeze Dark. An explicit Breeze dependency was unnecessary because the setup hook could discover these themes through Papirus's existing symlinks.

The Papirus Maia closure decreased from 996.7 MiB to 635.2 MiB. Its closure now consists of the Papirus closure plus the Papirus Maia package itself.

These results support the proposed optimization.

My remaining concern is that the change removes the transitive availability of the `hicolor-icon-theme` setup hook. Since the Nixpkgs manual currently recommends propagating parent icon themes, I think we should also clarify the documentation to explain when propagation is necessary and when ordinary build inputs are sufficient.
