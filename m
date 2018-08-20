From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: make configurable, can whitelist applications
Date: Mon, 20 Aug 2018 16:29:51 +0000
Message-ID: <45306.c414379212@nixpkgs.nixlore.dev>
In-Reply-To: <45306@nixpkgs.nixlore.dev>
References: <45306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45306#issuecomment-414379212
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, as I understand it, the reason some gnome apps are hardcoded in is because geoclue doesn't have a "drop-in" mechanism for additional config files. So it's a real pain for installed applications to add themselves. This seems like a mistake, but not much we can do about it.

However, if we generate the file like this then *we* can allow modules to configure their own rules, even though upstream doesn't give us a drop-in mechanism. This seems like a win to me.
