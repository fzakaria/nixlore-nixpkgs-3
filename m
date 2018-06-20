From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mattermost: 4.10.0 -> 5.0.0
Date: Wed, 20 Jun 2018 19:07:01 +0000
Message-ID: <42306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42306
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There is a new version of Mattermost.

###### Things done

The new version of `mattermost-server` changes the binary name again. Instead of using symlinks to continuously patch over their binary name changes, let's hope they have finally settled on `mattermost` and use that. 

I've built and tested this on NixOS with a 70ish person deployment.

Warning: this version makes some breaking changes, like disabling the v3 API and requires you to put all the schemes you want turned into links on a whitelist. The full list of important changes is at https://docs.mattermost.com/administration/important-upgrade-notes.html.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42306
base-commit: b717ca8e45a6ba6925e00d7782baf5fb1ce5674b
