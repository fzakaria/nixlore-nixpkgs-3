From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prometheus 2.x support for 18.03
Date: Mon, 22 Jan 2018 21:34:41 +0000
Message-ID: <34166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34166
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Prometheus 2 contains several [breaking changes](https://prometheus.io/docs/prometheus/2.1/migration/).

Most relevant to NixOS are:
1. Command line parameters changed
2. New storage engine

---

1. can be dealt with in the module and should not affect the user.

2. however makes the data incompatible and there seems to be no possibility of migrating the data.

The question is now how can we handle this for 18.03.

1. Just replace Prometheus 1.8 with Prometheus 2.1 and set the storage location to one different from the 1.x version. 1.x => `/var/lib/prometheus/metrics` 2.x => `/var/lib/prometheus/data`.
2. Make both Prometheus version available and allow the user to select which one to use. Again with the storage folders different as above.
3. Same as 2. but make the choice depend on `system.stateVersion`

/cc @benley @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34166
