From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reproducible builds: GZIP timestamps
Date: Wed, 29 Apr 2020 19:44:59 +0000
Message-ID: <86348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86348
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As learned in https://github.com/NixOS/nixpkgs/pull/85659 gzip puts timestamps into headers of output files breaking reproducibility of packages. This can be fixed by calling gzip with `-n` argument.

In this issue, @FRidh suggested the following:
> Maybe gzip should have a setup hook that exports GZIP="-n"?

At first sight, this seems like a way to go, but further investigation shows that "This feature will be removed in a future release of gzip." - source: https://www.gnu.org/software/gzip/manual/html_node/Environment.html

Debian wiki does not mention this removal at all: https://wiki.debian.org/ReproducibleBuilds/TimestampsInGzipHeaders

Do we still want to do this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86348
