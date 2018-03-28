From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manual fails to build on master
Date: Wed, 28 Mar 2018 18:04:44 +0000
Message-ID: <37903.c376980838@nixpkgs.nixlore.dev>
In-Reply-To: <37903@nixpkgs.nixlore.dev>
References: <37903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37903#issuecomment-376980838
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated the xsltproc thing a bit more:

1. the `xsltproc` has a patch to remove the recursion.
2. `xsltproc-ns` does not have an equivalent patch.

I went for adding an equivalent patch to `xsltproc-ns`:

* https://github.com/coreyoconnor/nixpkgs/tree/master/pkgs/data/sgml%2Bxml/stylesheets/xslt/docbook-xsl

which might be overly aggressive. If that does look reasonable I'll open a PR for it.
