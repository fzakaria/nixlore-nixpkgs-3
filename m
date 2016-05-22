From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: added option `security.acme.preliminarySelfsigned`
Date: Sun, 22 May 2016 22:10:20 +0000
Message-ID: <15562.c220859638@nixpkgs.nixlore.dev>
In-Reply-To: <15562@nixpkgs.nixlore.dev>
References: <15562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15562#issuecomment-220859638
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks mergeable to me :tada: for the documentation.

Out of the original scope of this PR but might be added: acme service will not work without routable network so it should really have `After = network-online.target` and `Requires = network-online.target`.

Using systemd.path is a good idea but should be added to nginx module itself and is out of scope of this PR
