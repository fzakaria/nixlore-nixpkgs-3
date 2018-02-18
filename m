From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firehol 3.1.5: package doesn't include firehol program by default
Date: Sun, 18 Feb 2018 19:16:45 +0000
Message-ID: <35139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35139
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The firehol derivation has a parameter `onlyQOS ? true`. 
So by default, the firehol package only includes `fireqos` (traffic shaping tool) but not `firehol` (firewall).

This is not really what a user expects from a package called "firehol".

I propose changing the default to `onlyQOS ? false` (or eliminate the parameter altogether) to make the `firehol` program available without override. No significant impact on build time or storage, just  few extra files.

/cc maintainer: @geistesk

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35139
