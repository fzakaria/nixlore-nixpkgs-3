From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mu: correctly install mu4e by moving it to emacs' load-path.
Date: Thu, 16 Nov 2017 04:14:01 +0000
Message-ID: <31722.c344810838@nixpkgs.nixlore.dev>
In-Reply-To: <31722@nixpkgs.nixlore.dev>
References: <31722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31722#issuecomment-344810838
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if this works for people I'm not against merging it, but I think the problem is a little deeper than just mu4e. There are quite a lot of Emacs derivations that will put themselves in subdirectories of site-lisp like JDEE for instance. Something like ```normal-top-level-add-subdirs-to-load-path``` is probably needed in site-start.el
