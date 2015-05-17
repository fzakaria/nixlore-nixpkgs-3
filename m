From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: More attributes for haskell-ng's interative environment
Date: Sun, 17 May 2015 17:46:46 +0000
Message-ID: <7874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7874
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my workflow, it would be nice if the `.env` environment worked more like the real package. In particular, I propose the following extra passthrough attributes for the shell environment:
- `base`: refers back to the "real" package. For example, `lens.env.base` would be equal to `lens`.
- `override`: behaves just like override on the original package. `lens.env.override f = (lens.override f).env`
- `overrideScope`: like `override`, overrides the scope of the original package and takes the env of the resulting package.

Any thoughts? @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7874
