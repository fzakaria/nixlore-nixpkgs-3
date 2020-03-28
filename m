From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: don't sort link flags
Date: Sat, 28 Mar 2020 12:41:25 +0000
Message-ID: <83379.c605442418@nixpkgs.nixlore.dev>
In-Reply-To: <83379@nixpkgs.nixlore.dev>
References: <83379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83379#issuecomment-605442418
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks!. I saw the example and it make somewhat sense. I am yet not
entirely sure I understand the issue that is being constructed there. I
guess it is the order in which they are registered during the build.rs
execution? That order must match the order symbols are being looked up
during runtime/linktime?

It a crate which must be linked with `-l static=a -l b` and will fail if it is linked with `-l b -l static=a`.
The order of linking is inherited from the order of the flags output by build.rs.

> We have a bunch of buildRustCrate tests in
`pkgs/build-support/rust/build-rust-crate/tests`. I tried to make it
easy to construct these kinds of tests in there. I am happy to assist or
take the first blow on it. I just don't want to postpone testing this as
otherwise it will never happen :) (Speaking of experience).

Should I copy my full example crate in nixpkgs or fetch it ?
