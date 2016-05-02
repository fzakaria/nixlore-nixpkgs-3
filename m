From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoctor: Init at 1.5.4
Date: Mon, 02 May 2016 09:04:45 +0000
Message-ID: <15135.c216161023@nixpkgs.nixlore.dev>
In-Reply-To: <15135@nixpkgs.nixlore.dev>
References: <15135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15135#issuecomment-216161023
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main question for whether to have a `full` version is whether the optional dependencies are very large (e.g. an optional dependency on Qt would count), and whether there are users who might want to avoid those dependencies (e.g. Git has an optional X11 dependency, but it's perfectly usable without, and there are scenarios like containers where you might want to have a small Git package). If either are not the case then it's probably better to drop the `full` version.
