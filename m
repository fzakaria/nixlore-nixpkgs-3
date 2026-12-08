From: "tuxnode" <tuxnode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc/packages/opengl: document Vulkan on non-NixOS
Date: Tue, 08 Dec 2026 09:10:21 +0000
Message-ID: <599127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599127
X-GitHub-Login: tuxnode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208091021.8F1K15j_f43O-oIaM0HXwPhUh8tAC0Qu5f58d5g7QU4@z>

Add document for vulkan on Non-NixOS

Related: #337761
Background: #9415 


## Things done

- Add a Vulkan section to the OpenGL package documentation.
- Explain that on non-NixOS systems the Nix-provided Vulkan loader may find
  the distribution's ICD manifests but cannot load the referenced driver
  libraries.
- List the typical errors users see.
- Recommend nixGL's `nixVulkanIntel` / `nixVulkanNvidia` wrappers.
- Warn against adding distribution library directories such as
  `/usr/lib/x86_64-linux-gnu` to `LD_LIBRARY_PATH`, because that can mix
  the distribution's glibc with Nix-built applications.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- [ ] Built on platform: not applicable, documentation-only change.
- [ ] Tested, as applicable: not applicable, documentation-only change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599127
base-commit: 34c19f9c5c1f9c76e1b0c3cbadc70b9c499f0105
