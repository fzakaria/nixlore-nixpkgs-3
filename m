From: "kowey" <kowey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnuplot on MacOS X (2nd attempt at #1166)
Date: Fri, 08 Nov 2013 16:23:07 +0000
Message-ID: <1190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1190
X-GitHub-Login: kowey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#1166 removed the emacs dependency and built with the aqua driver by default on Mac.  But there are two problems:
1. we need emacs for the Gnuplot Lisp code
2. this aqua driver thing seems to require that AquaTerm be installed on compile time

So this version sticks with the X11 version by default, but offers a top-level gnuplot_aquaterm that you can use to build a more Mac-y gnuplot.

I haven't yet dared contribute an Aquaterm derivation because I don't really know what I'm doing.  It's currently installed as a “framework” (/Library/Frameworks/AquaTerm.framework) which I dimly understand to be self-contained collections of libraries.  I imagine some future nixpkgs will be able to install frameworks too so you get something like ~/.nix-profile/Frameworks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1190
base-commit: b9f5b880e7893227b13c707d03bbafaf0f620855
