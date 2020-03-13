From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Checked maintainers
Date: Fri, 13 Mar 2020 02:14:36 +0000
Message-ID: <82461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82461
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Since https://github.com/NixOS/nixpkgs/pull/66361 was merged, the maintainers list is accumulating a lot of handles without `githubId`s, or other problems such as misspelled `githubId` (partial fix in #82446) or missing name or email.

(Updated) This PR implements maintainer checks, evaluated by @GrahamcOfBorg once NixOS/ofborg#438 is merged. This guards against all of above problems. For additional convenience (and because it's possible), the error shows the correct `githubId` if it's missing:
```
lib.maintainers.infinisil: If `github` is specified, `githubId` must be too.
The GitHub ID for GitHub user infinisil is 20525370:
    githubId = 20525370;
```
All of the problems were also fixed in an initial commit, which was done by copy pasting directly from the error.

Ping @grahamc, ping @roberth for the module stuff

###### Things done

- [ ] <s>Confirmed that ofborg can catch maintainer list errors</s>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82461
base-commit: 6f6d2124fc890c41c7aaf0bee50f386866d30c15
