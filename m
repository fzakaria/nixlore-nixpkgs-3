From: "jprudent" <jprudent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnidiff: init at 0.8.0
Date: Tue, 17 Nov 2026 16:11:59 +0000
Message-ID: <581923.c6953679915@nixpkgs.nixlore.dev>
In-Reply-To: <581923@nixpkgs.nixlore.dev>
References: <581923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581923#issuecomment-6953679915
X-GitHub-Login: jprudent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117161159.epU3OHoM8F_uFVliR6UuDPF_6isN-oRjAIjecrxOTSg@z>

I opened https://github.com/gs-101/nixpkgs/pull/1 against this branch:

- bumps omnidiff to 0.5.0
- adds `pkg-config` + `oniguruma`, because current nixpkgs's `rustPlatform` sets `RUSTONIG_SYSTEM_LIBONIG=1` and syntect enables the onig backend

I tested the updated recipe against the nixpkgs pin in my machines flake (2026-11-13): it builds, the binary reports `omnidiff 0.5.0`, and the check phase passes. Merging https://github.com/gs-101/nixpkgs/pull/1 into `feat/omnidiff` updates this PR.
