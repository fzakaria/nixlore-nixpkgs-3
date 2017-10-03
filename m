From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system.stateVersion behavior undocumented when containers are used
Date: Tue, 03 Oct 2017 12:28:05 +0000
Message-ID: <30056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30056
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I updated my nixos-17.03 to nixos-17.09 today. My postgresql server located in a declarative container didn't start.
My host system had ```system.stateVersion = "17.03";``` and I implicitly assumed it would get propagated to the containers but it doesn't, so ```services.postgresql.dataDir``` changed 
I'm not really sure how to approach this issue, because every behavior I can think of has downsides but at least there should be a warning in the release notes and the nixos documentation for declarative containers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30056
