From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] voxtype: add OSD frontends, fix PATH wrapping, enable upstream features
Date: Fri, 17 Jul 2026 16:51:29 +0000
Message-ID: <542882.r4724551855@nixpkgs.nixlore.dev>
In-Reply-To: <542882@nixpkgs.nixlore.dev>
References: <542882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542882#pullrequestreview-4724551855
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260717165129.y9GJ-sj325xnrukMtPFeYhqM1a73fuQMlS6gv8Vro1g@z>

## Pull request overview

This PR updates the Nixpkgs `voxtype` packaging to ship/enable the upstream OSD frontends (GTK4) and fixes runtime binary discovery by adjusting wrapper PATH handling so `voxtype` can find its companion binaries (e.g. `voxtype-osd-gtk4`) at runtime.

**Changes:**
- Enable upstream v0.7.5 feature flags for the ONNX variant, and add optional build support for `osd-gtk4` / `osd-native`.
- Fix `voxtype` wrapper PATH so `$out/bin` is included, allowing the daemon/OSD launcher to find frontend binaries shipped in the same output.
- Enable `osd-gtk4` support by default for `voxtype-onnx` and `voxtype-vulkan` in `all-packages.nix`.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Enables `osdGtk4Support` for the two exposed `voxtype` package variants so OSD works out of the box. |
| pkgs/by-name/vo/voxtype/package.nix | Adds OSD feature toggles/deps and fixes PATH wrapping by prefixing `$out/bin` for runtime frontend discovery. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
