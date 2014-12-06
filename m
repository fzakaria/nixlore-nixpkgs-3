From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add eid-mw: authenticate & sign with Belgian eID identity cards
Date: Sat, 06 Dec 2014 14:42:50 +0000
Message-ID: <5125.c65899105@nixpkgs.nixlore.dev>
In-Reply-To: <5125@nixpkgs.nixlore.dev>
References: <5125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5125#issuecomment-65899105
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized a problem with using a wrapper that adds the library to the user's nssdb: It's also not stateless, because it has to be removed again when eid-mw is uninstalled :cry:.

What is the behaviour of nss when libraries are missing?
