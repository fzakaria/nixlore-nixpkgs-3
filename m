From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Wed, 15 Feb 2017 06:44:25 +0000
Message-ID: <16654.c279930388@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-279930388
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I kept it for two reasons:

Ok. Two things come to mind:

* We can make the 'program' attribute optional then. (Or is it already? Looks like it but the documentation doesn't say...)

* Why was security.wrapper made an attrset instead of a list (like the old interface)? In a way I can see a _set_ being more suitable (it automatically prevents duplicates), but the new API requires more typing (on keyboard). If we kept the list type we could use a simpler "mkRenamedOptionModule".

The 2nd bullet point is just a small rant on my part, because I feel the list -> attrset change is unrelated to this PR.
