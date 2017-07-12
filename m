From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to maintain a long-lived custom nixpkgs tree?
Date: Wed, 12 Jul 2017 11:36:45 +0000
Message-ID: <27312.c314743120@nixpkgs.nixlore.dev>
In-Reply-To: <27312@nixpkgs.nixlore.dev>
References: <27312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27312#issuecomment-314743120
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth Checking the [PRs you have made to nixpkgs](https://github.com/nixos/nixpkgs/pulls?utf8=%E2%9C%93&q=is%3Apr%20author%3Avolth) it looks to me like you are getting a mix 2(i) and 2(ii). Sometimes the upstream maintainer merges your history for 2(i) and sometimes they rewrite the history for 2(ii). Guess it depends on the individual preference of the upstream maintainer?

Just to illustrate with a couple of examples...

- #27125: Your history has been rewritten by nixpkgs upstream. Case 2(ii). This will lead to tricky conflicts when you merge from master if (a) you have made further changes on your branch after that PR or (b) somebody else as made further changes upstream or (c) both. Git won't be able to help in this situation because it can't see the relationships between those changes. You will need to read through the whole diff and work out what to do yourself.
- #26980: Your history has been merged by nixpkgs upstream. Case 2(i). You can continue to work on this code on your branch, and other people can make independent changes upstream, and Git will take care of this nicely: the changes will be merged automatically except where there is a direct conflict between the new changes on the branches.

So in my mental model you are being given a portion of tech debt every time somebody merges your changes without taking your history and this will create work in cases there multiple people are working on the same code during the time that it takes to loop changes through the master branch and back to you.
