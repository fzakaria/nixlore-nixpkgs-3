From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud-client/owncloud-client/qtkeychain: Fix GNOME keyring integration
Date: Thu, 24 Oct 2019 20:28:29 +0000
Message-ID: <71874.c546089083@nixpkgs.nixlore.dev>
In-Reply-To: <71874@nixpkgs.nixlore.dev>
References: <71874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71874#issuecomment-546089083
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should be unrelated but seems like the client has trouble blitting its window,
> it remains empty sometimes.

I doubt that has anything to do with my pull request. Could you please check whether you also have this problem on the master branch?

> As discussed n one of the previous PRs, we should build with libsecret support by default, unconditionally.

Enabling libsecret by default breaks the following packages: matrique/spectral-unstable, psi-plus, quaternion, trojita. I did not want to introduce a breaking change, and I did not want to touch unrelated packages. That's why I did it this way. I see two alternatives to my solution:

1. Change the default of withLibsecret to true.
2. Always build qtkeychain with libsecret. No withLibsecret option.

With alternative 1, one could change the breaking packages to withLibsecret = false. I could do that, if you want. Alternative 2 means breaking these four packages. Someone would have to fix them.

How do we proceed?

PS: This is my first contribution to NixOS.
