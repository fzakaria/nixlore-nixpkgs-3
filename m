From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 18.09 incompatible with 18.03 ddclient configuration
Date: Sat, 27 Oct 2018 13:10:55 +0000
Message-ID: <49258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49258
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
ddclient.domain option was changed to ddclient.domains, but instead of maintaining backwards compatibility the type was changed to a list of strings, which also was not in the release notes, which makes this a bug.

I don't see why the type was not simply changed to an or of a string and a list of strings in order to maintain compatibility. 

### Steps to reproduce
Try to upgrade 18.03 with ddclient.domain = "foo.bar.com"; 

## Technical details
Any released 18.03 version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49258
