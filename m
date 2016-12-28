From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "Git" gem type install oddness
Date: Wed, 28 Dec 2016 14:12:56 +0000
Message-ID: <21467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21467
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The "git" gem type (that is, fetching gems from git, rather than from rubygems), while available, doesn't appear to be used in nixpkgs, and so doesn't appear to work properly -- although it's hard to properly attribute the issue based on available data.

### Steps to reproduce
In the context of `pkgs/applications/misc/taskjuggler/3.x/gemset.nix`, applying the following diff:
```
   "taskjuggler" = {
     version = "3.6.0";
     source = {
-      type = "gem";
-      sha256 = "0ky3cydl3szhdyxsy4k6zxzjlbll7mlq025aj6xd5jmh49k3pfbp";
+      type = "git";
+      url = "https://github.com/taskjuggler/TaskJuggler/";
+      rev = "e0ff1dd39caba7e7c0ec2f4dbc195a59ba3afa0e";
+      fetchSubmodules = false;
+      sha256 = "1dm0c5j02ilmzqsvwmfvrpd79rkkzvk2xgpg2xvc0wlz4w9japj0";
     };
```
..leads to a the following difference in installed artifacts:
```
## type = "gem"
/nix/store/4cpg48076s405x28bcz4gnkkghhiyyln-taskjuggler-3.6.0/bin/:
bundle   colortab      term_mandel  tj3d            tj3ss_sender    tj3ts_summary
bundler  decolor       tj3          tj3man          tj3ts_receiver  tj3webd
cdiff    term_display  tj3client    tj3ss_receiver  tj3ts_sender

/nix/store/q4bzp6788pn880bjq5vwsn632yrc6ycl-ruby2.0.0-p647-taskjuggler-3.6.0/bin/:
tj3        tj3d    tj3ss_receiver  tj3ts_receiver  tj3ts_summary
tj3client  tj3man  tj3ss_sender    tj3ts_sender    tj3webd

## type = "git"
/nix/store/l7lpryzhn48ydpyl4023fhk1alyhmm45-taskjuggler-3.6.0/bin/:
bundle  bundler  cdiff  colortab  decolor  term_display  term_mandel
```
## Technical details

* System: 17.03.git.c647899 (Gorilla)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "17.03.git.c64789937b" (local modification atop de99dc50495e0fb75a039586b882d1cd1b51eb0b)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21467
