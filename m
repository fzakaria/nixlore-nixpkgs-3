From: "brprice" <brprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [RFC]: nixos/opendkim: umask, extraConfig options
Date: Mon, 20 Jan 2020 19:34:18 +0000
Message-ID: <78126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78126
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivated by #27260 (by default opendkim creates a socket whose permissions do not allow postfix to talk to it), we add a umask option. Since this would clash with configFile, we change that to an extraConfig string which is merged with the umask option to create the actual config file.
This does not add any new functionality, but I think it is cleaner this way.

This has been running on my mailserver with no problems (indeed, the instantiated configuration of opendkim is the same as it was using configFile).

Obviously there is some debate to be had as to whether we want this patch.
If we do, I have a couple of questions to clear up before merging:
 - This removes the configFile option - does any deprecation need to happen?
 - What type should the umask option have?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78126
base-commit: 1b05fd2a347aacdf968ac03823b79e2c19061bde
