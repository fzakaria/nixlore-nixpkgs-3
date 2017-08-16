From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiple outputs and propagation
Date: Wed, 16 Aug 2017 22:45:35 +0000
Message-ID: <28326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28326
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently (pre-17,09), `mkDerivation` rewrites dependencies to use the `dev` output. But for propagated dependencies, I think it would be better if

1. The `dev` output is not propagated, if it was selected automatically.
2. Other outputs propagated by the `dev` output *are* propagated.

This reflects a common case where headers are only needed at build-time, but libraries are need forever.

This does add complexity. The true solution however (which I should open another issue for) is just getting rid propagated dependencies as a single concept altogether, and treating all the language-specific reasons why separately and explicitly, but that is a much larger project.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28326
