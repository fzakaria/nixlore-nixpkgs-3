From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: De-privilege the haskell platform
Date: Sat, 05 Apr 2014 22:48:11 +0000
Message-ID: <2138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2138
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, haskell platform versions of packages are used as dependencies by default even if there are newer versions available. In my experience (and from talking to other haskell devs), though, the haskell platform isn't really all that relevant for haskell development. IMO we should have pre-built `ghcWithPackages` envs that match the platform, but other than that use the same policies for the platform packages as everything else.

For an example of the kinds of issues this causes, see ekmett/trifecta#23

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2138
