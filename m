From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tbs: updated to kernel-4.14
Date: Tue, 01 May 2018 15:14:24 +0000
Message-ID: <39389.c385696234@nixpkgs.nixlore.dev>
In-Reply-To: <39389@nixpkgs.nixlore.dev>
References: <39389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39389#issuecomment-385696234
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ck3d I found that there's a conflict between the kernel module for dvb-core (dvb-core.ko.cz) and the one contained in this package (dvb-core.ko). The kernel version gets loaded, which is missing the dvb_create_media_graph symbol. I'm testing if xz compressing dvb-core.ko will be enough to fix this.
