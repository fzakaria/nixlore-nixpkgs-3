From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Mon, 20 Feb 2017 21:39:42 +0000
Message-ID: <17106.c281187569@nixpkgs.nixlore.dev>
In-Reply-To: <17106@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#issuecomment-281187569
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the pull request and addressed the remarks. The generation of the NetInfo file is optional and now produces a null-value, instead of the empty string, if unneeded.

I added the types accordingly. The problem with showing the default value of the bosConfig option is, that defaultText must not depend on derivations, which is not possible. I copied the text of the derivation and quoted the reference to the openafs package.
