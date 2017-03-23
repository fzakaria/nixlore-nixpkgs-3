From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rstudio: issues with darwin frameworks
Date: Thu, 23 Mar 2017 03:10:41 +0000
Message-ID: <24237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24237
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on updating R-studio and adding Darwin support. I'm having an issue where the compiler can't find `'CoreFoundation/CFAttributedString.h'` even though build dependencies include`CoreServices`, `AppKit`, and `ApplicationServices`. I added `darwin.apple_sdk.sdk` to the build dependencies, and now it can't find `'AE/AE.h'`. Should I be adding different build dependencies, or is this some issue related to pure/impure CoreFoundation as related to #23946 and #22571?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24237
