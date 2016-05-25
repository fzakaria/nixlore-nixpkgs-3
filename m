From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Git commands fail on OS X due to Apple's custom SSH config options
Date: Wed, 25 May 2016 04:16:08 +0000
Message-ID: <15686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15686
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using the `nixpkgs.git` (`git-minimal-2.80`) package on an OS X machine, git will complain about an invalid option when performing any action that parses the system SSH config:

```
$ git fetch
/etc/ssh/ssh_config: line 24: Bad configuration option: askpassgui
/etc/ssh/ssh_config: terminating, 1 bad configuration options
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```

...that option is Apple-specific for dealing with keychain storage of credentials and the ssh agent (both _AskPassGUI_ and _KeychainIntegration_). I don't know enough about Git's compilation options to figure out if there's a way to ensure those options are either ignored or accepted as valid on OS X hosts. Note that the version of Git installed via Homebrew does not have this issue, but nothing stood out to me with [how they compile](https://github.com/Homebrew/homebrew-core/blob/master/Formula/git.rb).
### Steps to reproduce

```
$ nix-env -iA nixpkgs.git
$ cd path/to/git/repository/
$ git fetch
```
## Technical details
- System: OS X 10.11.4 (15E65)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre83147.df89584"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15686
