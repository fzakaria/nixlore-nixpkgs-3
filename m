From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nsd: check config and zone files before start
Date: Thu, 12 Nov 2015 18:51:22 +0000
Message-ID: <10991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10991
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request is a followup and replacement to #9284. If this patch gets merged #9284 can be closed without merging. This patch is not squashed into one commit to preserve authorship.

The commit from #9284 makes the use of escaping in front of variable names unnecessary. This is how it should have been from the beginning, sadly the patch will break every NSD config out there.
The commit uses nsd-checkconf and nsd-checkzone to validate zone and config files before the systemd unit gets started. This will

1) make NSD fail on any errors. Till now it still started when errors where present in some zone files which made it possible to end up with a non working config without noticing it.
2) make deployments via nixops fail on zone errors.
3) fail if the old config style was detected. There is a special check to find out if escaped dollar signs are being used, in this case it shows an extra explanation besides NSDs error message.
4) give you a nice overview of you zone/config files and there check result in the journal.

I have also redone the deletion of old state files. The old way led to errors in some special cases.
All patches are tested and already integrated in my production systems without any problems.

@nbp @aszlig 

Update: The latest commit from https://github.com/NixOS/nixpkgs/pull/9284 which adds documentation of the new config behavior has now been added as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10991
base-commit: a70efc1ecd9753b15c8b3022a249f4fe697c51d1
