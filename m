From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ogre: replace broken hg clone url with http url (to speed up download)
Date: Sat, 26 Sep 2015 18:58:42 +0000
Message-ID: <10080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10080
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old package expression had two problems:
- source download link was broken
- when working, it downloaded almost 400 MB of data because it cloned the entire mercurial repo, via http it's only about 140 MB.

If mercurial download is preferred I can change the commit because this url works with mercurial: `https://bitbucket.org/sinbad/ogre`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10080
base-commit: 8da40f902e3733bc5abcdea0b2d81237c33c1189
