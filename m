From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: add option to use nix output hash as tag
Date: Fri, 06 Jul 2018 11:14:26 +0000
Message-ID: <42781.c403004805@nixpkgs.nixlore.dev>
In-Reply-To: <42781@nixpkgs.nixlore.dev>
References: <42781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42781#issuecomment-403004805
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all the feedback.
I’ve implemented the proposed changed and adapted the documentation and release notes.

A nix builtin function would be nice indeed. I’ve experimented a little bit with `placeholder "out"`, but that doesn’t work because I can’t manipulate its return value by passing it to other nix functions because `placeholder` only returns a magic string which will be substituted with the real value later at build-time.
