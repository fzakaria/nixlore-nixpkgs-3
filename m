From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-combined.nix: make test set consistent with release-small.nix
Date: Mon, 07 May 2018 17:12:03 +0000
Message-ID: <40131.c387135588@nixpkgs.nixlore.dev>
In-Reply-To: <40131@nixpkgs.nixlore.dev>
References: <40131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40131#issuecomment-387135588
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I’m intereated in is if we can just concat the small releases jobs in combined? That would automate this process for us.

Should be possible with a little refactoring. release-combined.nix maps tests over supportedSystems like this: `(all nixos.tests.firewall)`, release-small.nix doesn't. I think the easiest solution is to import a common list of tests from a separate file.
