From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.mkMerge composes in reverse order
Date: Wed, 27 Feb 2019 09:06:54 +0000
Message-ID: <56449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56449
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mostly apparent for `extraConfig` fields which get concatenated. The content is the reverse order of the contents of the individual fragments. Which can be quite surprising, especially in one expects later fragments to override previous options (which is a fragile way, but still, striving to cause least surprise).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56449
