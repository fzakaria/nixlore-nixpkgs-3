From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: 1.10.10 -> 1.10.13
Date: Thu, 31 Dec 2026 06:44:19 +0000
Message-ID: <594509.rc5106801182@nixpkgs.nixlore.dev>
In-Reply-To: <594509.rc5051688001@nixpkgs.nixlore.dev>
References: <594509@nixpkgs.nixlore.dev> <594509.rc5051688001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594509#discussion_r5106801182
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq1/package.nix b/pkgs/by-name/bi/bisq1/package.nix

 Thanks for raising this. I rebased onto recent master since those comments; on the current tree `zulu21.override { enableJavaFX = true; }` still selects the fx build (21.0.13.0.3), while plain zulu21 is 21.0.13.1, so the fx artifact is still behind on the security patch.

I’d rather not mix a zulu update into this bisq1 PR, so I’ll keep the override unchanged here and wait for #607526 to merge, then rebase this PR and verify it picks up 21.54.201 / 21.0.13.1. (If that PR stalls, we can test removing the override in a follow-up, since Bisq bundles its own JavaFX jars, but I’d keep the runtime behavior unchanged in this PR.)
