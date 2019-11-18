From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rspamd: Specify correct type for fuzzy worker
Date: Mon, 18 Nov 2019 13:04:06 +0000
Message-ID: <73689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73689
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rspamd module has an incorrect type declaration The types require the fuzzy worker to be specified as `fuzzy_storage` but rspamd only accepts `fuzzy` as the worker type.

Perhaps the author just falsely assumed https://rspamd.com/doc/workers/ to be an authoritative list of worker types. That documentation of rspamd is wrong.

If `fuzzy_storage` is specified rspamd will emit a warning that this worker type does not exist, and `fuzzy` is not amissable.


###### Notify maintainers

cc @griff

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73689
base-commit: c4c56525043afbca6c386797d090c2a64fc39dc2
