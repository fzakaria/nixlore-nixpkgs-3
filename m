From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: basalt-monado
Date: Wed, 30 Dec 2026 23:10:54 +0000
Message-ID: <607493.c8237600118@nixpkgs.nixlore.dev>
In-Reply-To: <607493@nixpkgs.nixlore.dev>
References: <607493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607493#issuecomment-8237600118
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shouldnt, i fixed this locally in my config and the issue boils down to that upstream uses an older version of a library than NixOS provides for it. That update was a breaking change for this specific case.

https://github.com/ToasterUwU/nixos-config/blob/f09959a548ec2c670121946787d8693d5850004b/hosts/Barbara/vr.nix#L42-L48

https://gitlab.freedesktop.org/mateosss/basalt/-/work_items/34

It mentions here that its an issue with nixpkgs, so im not really sure what exactly needs to be done by who, but just updating the actual package is unlikely to be the fix.
