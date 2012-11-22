From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Thu, 22 Nov 2012 15:56:35 +0000
Message-ID: <185.c10638445@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10638445
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- offline distutils:

For the record @shlevy clarified the situation on IRC, if I understand correctly: unless you have explicitly enabled chroot builds in your configuration it is possible for builders to download stuff on your local system, but Hydra will not do this. This means the risk of breaking things is considerably reduced. It also makes the distutils patch less interesting. I guess it's better to have it though, since it is a cross platform way to prevent easy_install from downloading dependencies.
- X with mesa: 

Mesa depends on python (for building, I think), so if we get something wrong we could potentially break Xorg, so we definitely want to avoid that.
