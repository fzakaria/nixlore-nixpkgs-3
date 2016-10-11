From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tar references gzip out of the path.
Date: Tue, 11 Oct 2016 12:03:43 +0000
Message-ID: <13783.c252898322@nixpkgs.nixlore.dev>
In-Reply-To: <13783@nixpkgs.nixlore.dev>
References: <13783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13783#issuecomment-252898322
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found it to be inconsistent for mesos package.
It optionally need to extract different archives. I patched it some time ago to use full nix path for `tar` https://github.com/NixOS/nixpkgs/pull/17294
But now if it tries to extract `tar.gz` it needs `gzip` which can't be found in its path.
@peti how should I provide both `tar` and `gzip` to `mesos-slave` service?
