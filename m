From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: nginx support
Date: Wed, 26 May 2021 22:17:17 +0000
Message-ID: <84446.c849158028@nixpkgs.nixlore.dev>
In-Reply-To: <84446@nixpkgs.nixlore.dev>
References: <84446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84446#issuecomment-849158028
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just thought a bit about my wordpress improvements PR (https://github.com/NixOS/nixpkgs/pull/96910) and I think the following change may be benefical to do in a separate commit:
https://github.com/NixOS/nixpkgs/pull/96910/commits/229d6a530b0d410379eecd93eff30c5b85b9ea5a?w=1
(it would also need to be adapted for nginx and the documentation would need to be updated).

This would be a breaking change if somebody relies on accessing the attributes directly. But as there is a virtualHost attribute currently I think this is unlikely. Still this would need to be discussed before.

Another idea would be to just fix the virtualHost attribute to work with nginx also (or add an attribute ${webserver}.virtualHost) so we could change this in the future transparently. This may be easier to get merged rather soonish than the other idea.
