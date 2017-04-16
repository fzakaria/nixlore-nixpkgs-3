From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-open: init at 1.3.0
Date: Sun, 16 Apr 2017 15:01:50 +0000
Message-ID: <24938.c294356231@nixpkgs.nixlore.dev>
In-Reply-To: <24938@nixpkgs.nixlore.dev>
References: <24938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24938#issuecomment-294356231
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I mean is, `git-open` assumes git is in PATH, which may or may not hold (i.e., it is a runtime impurity). I expected the reason you added `git` to build inputs was to ensure its availability at runtime.
For optional features i think it's okay to fail at runtime if it's clear to the user how to resolve it, but if it's a basic requirement for the program to work at all it should be patched in/wrapped.
