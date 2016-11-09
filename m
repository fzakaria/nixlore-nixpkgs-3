From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document what .cc means
Date: Wed, 09 Nov 2016 11:49:23 +0000
Message-ID: <20270.c259396922@nixpkgs.nixlore.dev>
In-Reply-To: <20270@nixpkgs.nixlore.dev>
References: <20270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20270#issuecomment-259396922
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`.cc` means a C/C++ compiler with a command-line syntax compatible with GCC, i.e. GCC or Clang. In fact it was called `.gcc` until recently.

In general it should not be necessary to specify `gcc` as a build input, but maybe `buildStackProject` interferes with this in some way. (@peti?) Also note that `libm` is part of Glibc, not GCC.
