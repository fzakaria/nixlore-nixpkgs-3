From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running nginx master process as root no longer works correctly
Date: Sun, 05 Apr 2020 20:18:35 +0000
Message-ID: <84391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84391
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #56255 broke `services.nginx.user = "root";` -- first discovered in https://github.com/NixOS/nixpkgs/pull/56255#issuecomment-608048848.

### Quick summary

* Before that PR, the systemd service ran as `root`, so the nginx master process ran as root, and then the worker processes ran as an unprivileged user (`user nginx nginx` [here](https://github.com/NixOS/nixpkgs/pull/56255/files#diff-795fa65a7c41a479084de826e4e2e65cL50), or `nobody` by default if thta line is not given).
* Now the systemd service runs as `nginx`, including the master process.

When you change the default back to root (e.g. because your setup needs the master process to be root, or for replicate the setup as it was in 19.09) using `services.nginx.user = "root";`, it does not work out of the box.

### Reason

That is because the module now assumes that nginx will run only as 1 user, and it sets file system permissions that way. But nginx running as root makes nginx drop privileges to `nobody` or the configured `user username usergroup`, and the file system permissions are not set up correctly for that as shown in https://github.com/NixOS/nixpkgs/pull/56255#issuecomment-608048848.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84391
