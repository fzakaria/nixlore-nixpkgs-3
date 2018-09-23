From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Sun, 23 Sep 2018 14:21:17 +0000
Message-ID: <47059.c423820108@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-423820108
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`valac` is generating the gir which means our gobject-introspection patches have no effect. Not sure why it doesn't declare a library name, though that wouldn't have fixed the absolute path issue anyway.

A similar behavior can be seen with `granite`, eg. in `nix-shell -p granite gobjectIntrospection 'python3.withPackages (p: [p.pygobject3 ]) --command python` `from gi.repository Granite` fails as it can't find the required typelibs (first one it tries is `Gee`).

So it looks like gobject introspection is quite broken in vala and we've just been «lucky» not to have run into it before (I guess there's not that many apps written in eg. pyhton or js that use these vala libraries). I guess we'll have to fix vala to get things to work out of the box :(

This is probably outside the scope of this PR though, I'll create a separate issue.
