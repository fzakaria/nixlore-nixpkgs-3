From: "Ironship" <Ironship@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wordhunter: init at 1.1.6
Date: Mon, 21 Dec 2026 13:12:25 +0000
Message-ID: <543250.c7913158450@nixpkgs.nixlore.dev>
In-Reply-To: <543250@nixpkgs.nixlore.dev>
References: <543250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543250#issuecomment-7913158450
X-GitHub-Login: Ironship
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to **1.2.0** (standalone native Rust/egui AppImage, replacing the Tauri/WebKitGTK 1.1.6 build).

- Release: https://github.com/Ironship/WordHunter/releases/tag/WordHunter1.2.0
- Fetches pinned AppStream metainfo from the \WordHunter1.2.0\ release tag (since the 1.2.0 AppImage does not bundle it yet) and rewrites \Exec=wordhunter-native\ -> \Exec=wordhunter\ and \<binary>word-hunter-rustified</binary>\ -> \<binary>wordhunter</binary>\.
- Preserves \maintainers = [ lib.maintainers.ironship ]\ and \.overrideAttrs (_: { strictDeps = true; })\.
- Verified in upstream CI (\packaging-validation.yml\ Nix build + \desktop-file-validate\ + \ppstreamcli validate\ + Xvfb smoke test): https://github.com/Ironship/WordHunter/actions/runs/50807423512/job/156796731889
