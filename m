From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: Use dbus socket unit shipped by upstream
Date: Wed, 20 May 2020 22:07:29 +0000
Message-ID: <88101.c631753330@nixpkgs.nixlore.dev>
In-Reply-To: <88101@nixpkgs.nixlore.dev>
References: <88101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88101#issuecomment-631753330
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis That patch exports `$DBUS_SESSION_BUS_ADDRESS` for me and fixes the problem.

On other details, it seems this might(?) because of how a specific way an applications asks for gpg-agent or pinentry (not sure how it works). Without the patch and without `$DBUS_SESSION_BUS_ADDRESS` in the user env, Thunderbird is able to decrypt emails but VSCode is unable to sign commits. With the patch, signing commits through VSCode works.
