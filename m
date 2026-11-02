From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Mon, 02 Nov 2026 21:52:59 +0000
Message-ID: <582335.r5743925963@nixpkgs.nixlore.dev>
In-Reply-To: <582335@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#pullrequestreview-5743925963
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102215259.VwHnJkxoITO5tqlHC1a9MFowUvaJRAPxLyZwEXc86n8@z>

Looking upstream this seems to act as a web browser (meaning you can use it to browse the web), meaning that it falls under the Nixpkgs browser security rules:

1. Upstream must keep up-to-date with their upstream (Chromium it seems in this case) and able to release non-trivial updates from their upstream within a few hours.
2. An active nixpkgs committer is listed in this package to merge patches within a few hours, generally once or twice a week.

These rules exist because browser are of particular importance in our security profile; they process untrusted inputs by design.
https://nvd.nist.gov/vuln/search?cpeFilterMode=cpe&cpeName=cpe:2.3:a:google:chrome:156.0.8078.70:*:*:*:*:*:*:*&resultType=records
