From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mas: build from source
Date: Tue, 29 Dec 2026 00:56:19 +0000
Message-ID: <573304.c8169769315@nixpkgs.nixlore.dev>
In-Reply-To: <573304@nixpkgs.nixlore.dev>
References: <573304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573304#issuecomment-8169769315
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229005619.5ZDkaZO7UVfQD5I3u-vbV4_vZMgtMGHYzFwWaSVBTTE@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573304`
Commit: `d462366aaaa6f4567c76cb9e8648057cd37b2813`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- mas

---

mas
<pre>error: Cannot build '/nix/store/c376vn76sfa97q2ligrnzc4ycr8bi5i5-mas-7.0.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/hxs7mnl21ay20w7imws8xqx1izzka5sv-mas-7.0.0
       Last 25 log lines:
       > [484 / 489]
       > error: SwiftCompile normal arm64 failed with a nonzero exit code. Command line:     cd /nix/var/nix/builds/nix-92191-3330248670
       >
       > [485 / 489] mas-product
       > /nix/var/nix/builds/nix-92191-3330248670/source/Sources/mas/Commands/MAS.Config.swift:50:4: error: no unsafe operations occur within 'unsafe' expression [#UnnecessaryEffectMarker::UnnecessaryUnsafe]
       >  48 |     var info = utsname()
       >  49 |      return unsafe uname(&info) == 0
       >  50 |   ? unsafe withUnsafePointer(to: &info.machine) { pointer in // swiftformat:disable indent
       >     |    `- error: no unsafe operations occur within 'unsafe' expression [#UnnecessaryEffectMarker::UnnecessaryUnsafe]
       >  51 |           unsafe pointer.withMemoryRebound(
       >  52 |                         to: CChar.self,
       >
       > /nix/var/nix/builds/nix-92191-3330248670/source/Sources/mas/Utilities/Output/Printer.swift:119:3: error: no unsafe operations occur within 'unsafe' expression [#UnnecessaryEffectMarker::UnnecessaryUnsafe]
       > 117 |
       > 118 |        private func print(_ items: [String], separator: String, terminator: String, to fileHandle: FileHandle) {
       > 119 |                 unsafe items.joined(separator: separator)
       >     |   `- error: no unsafe operations occur within 'unsafe' expression [#UnnecessaryEffectMarker::UnnecessaryUnsafe]
       > 120 |                   .appending(terminator)
       > 121 |                    .utf8
       >
       > [#UnnecessaryEffectMarker]: <https://docs.swift.org/compiler/documentation/diagnostics/unnecessary-effect-marker>
       > [#UnnecessaryUnsafe]: <https://docs.swift.org/compiler/documentation/diagnostics/unnecessary-unsafe></pre>
