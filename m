From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Properly wrap Git commands that are implemented in Perl.
Date: Mon, 02 Oct 2017 13:36:02 +0000
Message-ID: <30001.c333536102@nixpkgs.nixlore.dev>
In-Reply-To: <30001@nixpkgs.nixlore.dev>
References: <30001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30001#issuecomment-333536102
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that if git adds new perl programs ~~or rewrites old perl programs in another language~~, the wrapper will have to be updated. I propose that we iterate over git-exec/ and wrap all programs with a perl shebang, this way we will not have to maintain the wrapper.

This was not necessary to do in this PR and I don't mind that you've merged it.
