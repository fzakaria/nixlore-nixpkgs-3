From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] Add versions to packages missing it
Date: Thu, 24 May 2018 04:42:02 +0000
Message-ID: <41009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
See #41007 for more details.

Most of these were found with this command:

```
nix-env -qa -f. | grep -v '\-[0-9A-Za-z.-_+]*$' | grep -v '^hook$'
```

nixpkgs-unstable:

```
$ nix-env -qa -f channel:nixpkgs-unstable | grep -v '\-[0-9A-Za-z.-_+]*$' | grep -v '^hook$' | wc -l
88
```

PR HEAD:

```
$ nix-env -qa -f https://github.com/matthewbauer/nixpkgs/archive/normalize-names.tar.gz | grep -v '\-[0-9A-Za-z.-_+]*$' | grep -v '^hook$' | wc -l
18
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41009
base-commit: 11d26c797fb4010f5cae07848902e7fad8a9d3a9
