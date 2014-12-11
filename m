From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/31] Add Firefox Sync service
Date: Thu, 11 Dec 2014 23:06:36 +0000
Message-ID: <5301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5301
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request is about adding one of the Mozilla services [https://github.com/mozilla-services] to NixOS.  The intent being to make it easier for Firefox users to host their own data as much as possible. First, because this is possible and suggested [https://docs.services.mozilla.com/howtos/run-sync-1.5.html] and this would be nice for NixOS users as well.  Second, because NixOS provide easy ways for making and sharing small system images.

Currently, this work is neither using Apache nor nginx, but this might be an improvement on top the current branch.
This work was done by @ametaireau and my-self.

Firefox sync can be enabled by setting the option 

```
services.firefox.syncserver.enable = true;
```

in your NixOS configuration, and by updating `about:config` setting of Firefox to replicate the following line

```
services.sync.tokenServerURI: http://localhost:5000/token/1.0/sync/1.5
```

as explained in the documentation of the `enable` option.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5301
base-commit: 3d74b3810104878527f0fde8aad65908579a504e
