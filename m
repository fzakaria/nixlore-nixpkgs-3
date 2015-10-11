From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: apply a patch on Darwin for a clang bug
Date: Sun, 11 Oct 2015 15:23:30 +0000
Message-ID: <2986.c147210666@nixpkgs.nixlore.dev>
In-Reply-To: <2986@nixpkgs.nixlore.dev>
References: <2986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2986#issuecomment-147210666
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley @pikajude 

I got a `no matching constructor for initialization of 'NCursesForm'` error while bootstrapping the nixpkgs on the Darwin platform (using the master branch merged with the staging branch).
https://gist.github.com/taku0/36d1ef2666c088c50b96
Is this related to this pull request?

The `clangPatch` is deleted by 777617f987c1e3e44f0f399582bc1b2e2f113c42 (Aug 8). Almost identical patch is introduced by 3e8344d334d42824ac3061a919ac15b19a1bf21d (#3661, Aug 17), then deleted by 0a32eab91e7a547325958da2581933a98095d50c (staging branch, Oct 5).

I have no idea why 0a32eab91e7a547325958da2581933a98095d50c deletes the patch. I cannot find a issue or pull request that mentions the commit.
