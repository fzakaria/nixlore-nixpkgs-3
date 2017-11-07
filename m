From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] WIP: Python packages cleanup
Date: Tue, 07 Nov 2017 01:10:26 +0000
Message-ID: <30919.c342342170@nixpkgs.nixlore.dev>
In-Reply-To: <30919@nixpkgs.nixlore.dev>
References: <30919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30919#issuecomment-342342170
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only noticed this PR when it was merged: it was not ready.

1. This merge has broken the evaluation of master (for the purpose of `nox-review` and Travis, and `hydra` advancing the channel), fixed in #31340.

2. RedNotebook is a diary application, its users will not be reconciled with its sudden removal, and its old version does not show its age and works perfectly well. I'm restoring and updating it in #31341.

3. I do not understand or appreciate this approach to packages (particularly applications) that build fine, and just were not updated in a few years. First, they may have satisfied users who did not notice anything lacking and do not care to update; or the old version may even work better than the new. Second, it is often easier to update existing packages than to add new ones. (For instance you've removed Task Coach 1.3.22 when the latest version is 1.4.3. I guess that it has not changed much, and that its old expression is useful to package the update.)
