From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JAVA_FONTS support
Date: Wed, 28 Dec 2016 13:01:24 +0000
Message-ID: <21463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21463
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A part of Java is the environment variable JAVA_FONTS, which is a Java standard way to find ( see: http://www.ibm.com/support/knowledgecenter/SSYKE2_8.0.0/com.ibm.java.aix.80.doc/diag/appendixes/env_var/env_jvm.html for details). 

This is currently not set in any application, but this should be done. Additionally, a user should be able to override this per application, so this would require some wrapping for every Java package. 

The user visible problem is that Java applications do not show all TrueType Fonts which are installed. 

### Steps to reproduce
`grep -r JAVA_FONTS ~/nixpkgs` returns no results

## Technical details

All NixOS versions are affected.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21463
