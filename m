From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libinput: 1.32.0 -> 1.33.0
Date: Wed, 16 Dec 2026 13:58:54 +0000
Message-ID: <602730.c7773178271@nixpkgs.nixlore.dev>
In-Reply-To: <602730@nixpkgs.nixlore.dev>
References: <602730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602730#issuecomment-7773178271
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That does add actual support for the feature, not just ignore the change, so I think it might be worth keeping?

That's true, but the patch is just an upstream sway commit that isn't part of a release yet. The current sway release predates this libinput change, so I think it's reasonable to drop the patch for now since the build will no longer fail. The next sway release will include the required code for handling the new enum value anyways, so we will support the feature when sway supports it.

This is also what [Fedora](https://src.fedoraproject.org/rpms/sway/blob/rawhide/f/sway.spec#_138) currently does with sway 1.12 and libinput 1.32.

Apart from that, the changes lgtm.
