From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GDM wayland improvements
Date: Wed, 02 May 2018 21:28:09 +0000
Message-ID: <39615.c386127169@nixpkgs.nixlore.dev>
In-Reply-To: <39615@nixpkgs.nixlore.dev>
References: <39615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39615#issuecomment-386127169
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, looks like the plymouth service was underspecified. As can bee seen from the service files in the plymouth derivation `plymouth-quit-wait.service` should be wanted by `multi-user.target`. Adding this solves the issue for me (and makes the plymouth -> gdm transition smooth, which I'm pretty sure wasn't the case before).

~Pretty confident this should do it~: https://github.com/hedning/nixpkgs/commit/8081ea36480438b8b455cc78d9d37e9ea0774bc1
