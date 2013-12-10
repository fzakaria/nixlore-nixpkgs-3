From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Gnome desktop fix for glib-compile-schemas
Date: Tue, 10 Dec 2013 21:52:03 +0000
Message-ID: <1346.c30271787@nixpkgs.nixlore.dev>
In-Reply-To: <1346@nixpkgs.nixlore.dev>
References: <1346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1346#issuecomment-30271787
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this isn't enough by itself. I had to also wrap the session executables to find the schemas. e215435

Now they don't fail on this. `cinnamon-session-properties` seems to work fine, `cinnamon-session` fails on something else, reporting `failed to load session "cinnamon"`, but that might be because I was trying to run it inside my xfce4-session. Probably better look at it when we have all that the session needs (whole cinnamon, I presume).
