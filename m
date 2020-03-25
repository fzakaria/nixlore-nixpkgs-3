From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: add use-pkgs-prefix option to update script
Date: Wed, 25 Mar 2020 17:04:41 +0000
Message-ID: <83334.c603964236@nixpkgs.nixlore.dev>
In-Reply-To: <83334@nixpkgs.nixlore.dev>
References: <83334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83334#issuecomment-603964236
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added a opt-in switch, we may later want to make this into a switch for applications where they wouldn't have a prefix (E.g. ansible).

But, current usage looks like:
```
$ ./maintainers/scripts/update-python-libraries --commit --use-pkgs-prefix pkgs/development/python-modules/azure*
...
INFO:root:Finished updating packages.
INFO:root:Using pythonPackages. prefix for commits
INFO:root:Committing updates...
[update-python-script 1a6786a1d1d] pythonPackages.azure-mgmt-advisor: 3.0.0 -> 4.0.0
 1 file changed, 2 insertions(+), 2 deletions(-)
[update-python-script fae85508e54] pythonPackages.azure-mgmt-cognitiveservices: 6.0.0 -> 6.1.0
 1 file changed, 2 insertions(+), 2 deletions(-)
INFO:root:Finished committing updates
INFO:root:2 package(s) updated
```
