From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/doc: Allow olinks from options to the manual
Date: Thu, 14 Apr 2016 19:44:03 +0000
Message-ID: <14700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14700
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to use [`<olink>`](http://www.docbook.org/tdg/en/html/olink.html) tags inside NixOS options to reference sections from the manual. I've originally introduced it in #14476 to reference the Taskserver specific documentation from the options reference but as suggested by @nbp, this is now done here as a separate pull request to ensure greater visibility rather than being "hidden" in the Taskserver branch.

The build time for the manual is around 30s on my machine without this change and 34s with this change, so it shouldn't have a very big impact on the build time of the manual.

Olinks between the options reference and the manual now will look like this:

"More instructions about NixOS in conjuction with Taskserver can be found in the NixOS manual at **Chapter 15, Taskserver**." (the part in bold is the actual olink)

More documentation about olinks can be found here:

http://www.sagehill.net/docbookxsl/Olinking.html

Cc: @edolstra, @nbp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14700
base-commit: 358900674b9ecf85ef4add5fa36aa0eb94f76c36
