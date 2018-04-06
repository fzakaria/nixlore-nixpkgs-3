From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs module: Clean up platform options
Date: Fri, 06 Apr 2018 15:13:29 +0000
Message-ID: <38485.c379284635@nixpkgs.nixlore.dev>
In-Reply-To: <38485@nixpkgs.nixlore.dev>
References: <38485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38485#issuecomment-379284635
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I've removed the deprecation part for a separate PR.

This isn't just for cross compilation. If you want to do one of
  1. Specify alternative libc
  2. Specify exact ARM version

or many other such things for *native* builds it is necessary too.

I choose `localSystem` without much feedback one way or another a year ago. It's been the name in nixpkgs for 3 releases but probably little used. I wouldn't mind changing it as long as that doesn't slow down what I hope is a deprecation of `system`.
