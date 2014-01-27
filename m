From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssh: Append extraConfig to the generated config
Date: Mon, 27 Jan 2014 08:56:39 +0000
Message-ID: <1610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1610
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the extraConfig specified by the user is appended to the
beginning of the generate extraConfig. This behavior is not suitable as
any Match declarations specified in the extraConfig will break the
generated config. This is due to the way sshd parses statements after
the Match directive and groups them under the Match. Since there is no
method for closing a Match block, these must occur at the bottom of the
configuration file.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1610
base-commit: c0e93ca39d30fc5ace819040e2a25ef323e8bb36
