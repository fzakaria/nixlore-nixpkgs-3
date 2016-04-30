From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iscsiadm can't load modules, so let's update open-iscsi and patch it.
Date: Sat, 30 Apr 2016 17:09:13 +0000
Message-ID: <15060.c215979444@nixpkgs.nixlore.dev>
In-Reply-To: <15060@nixpkgs.nixlore.dev>
References: <15060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15060#issuecomment-215979444
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like this broke the iscsistart binary, it originally was staticly linked, and the nukeReferences removed locales to keep the closure down

but now its dynamic (upstream changed something?) and it fails to boot

and it cant just be reverted, this also fixes linking problems that closure-size caused, i'll file a PR when i get the full fix ready
