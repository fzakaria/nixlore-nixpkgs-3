From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift doesn't work with geoclue location provider
Date: Sun, 14 Oct 2018 13:37:23 +0000
Message-ID: <45994.c429627123@nixpkgs.nixlore.dev>
In-Reply-To: <45994@nixpkgs.nixlore.dev>
References: <45994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45994#issuecomment-429627123
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the dev's [blog](http://zee-nix.blogspot.com/2018/09/recently-in-geoclue.html):

> Drop all authorization from Geoclue and leave that to the geolocation portal. I've already dropped authorization for non-flatpak (i-e system) apps in git master. Once the portal is in place and GNOME shell and control-center have been modified to talk to it, we can drop all app authorizing code from Geoclue.

If I read this correctly, we'll still have to whitelist redshift and add `system=true`, to make sure it works for non-flatpak users.
