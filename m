From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: give melpa and melpa-stable own scope
Date: Tue, 06 Mar 2018 13:43:00 +0000
Message-ID: <36345.c370784791@nixpkgs.nixlore.dev>
In-Reply-To: <36345@nixpkgs.nixlore.dev>
References: <36345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36345#issuecomment-370784791
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't break anything, but interested in feedback if it does.

Suppose package `A` depends on `C-1.0` from Melpa Stable and package `B` depends on `C-20180305` from Melpa. Currently in Nixpkgs, this problem is treated by preferring the version from Melpa Stable. If Melpa and Melpa Stable are given their own scopes, then including `A` and `B` in the same configuration will pull in both versions of `C`, but Emacs will only load one. Critically, the user does not directly choose which one is loaded. (It will depend on the load path order, which depends indirectly on the order of packages in the Nix configuration.) This is a general problem with interpreted languages, but Emacs feels it very acutely.

I can't offer a deep solution to the problem, but count me as a strong -1 on creating multiple Emacs package scopes.

The surface problem here is that the packages in Melpa Stable are ancient garbage. I suggest we can solve that problem by dropping Melpa Stable. I have never found a case where a package in Stable worked, but a package in Melpa did not; however, I have found dozens of cases where a Stable package is broken, but the Melpa version works. In the event that a Melpa package is broken, we can always make an individual package override.
