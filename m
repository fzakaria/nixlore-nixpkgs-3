From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: terraform-providers: update-all doesn't find all modules anymore
Date: Mon, 23 Mar 2020 13:35:36 +0000
Message-ID: <83215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83215
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/applications/networking/cluster/terraform-providers/update-all` is a bash script querying GitHub's API manually via `curl`.

GitHub requires clients to support pagination, the script currently doesn't, but only queries the "first 100 repositories", meaning it doesn't discover (and update) all of them.

Maybe it's time to rewrite this script in something that can make use some higher-level GitHub API bindings, like Python.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83215
