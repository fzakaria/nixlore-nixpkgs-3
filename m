From: "SnVIZQ" <SnVIZQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd: Add thin-provisioning-tools binaries
Date: Wed, 04 Aug 2021 17:46:17 +0000
Message-ID: <46541.c892849964@nixpkgs.nixlore.dev>
In-Reply-To: <46541@nixpkgs.nixlore.dev>
References: <46541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46541#issuecomment-892849964
X-GitHub-Login: SnVIZQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SnVIZQ do you also have dm-cache mappings?

@ajs124 I'm not sure what exactly you mean by "dm-cache mappings", but my gut feeling is the answer is yes. The basic topology si like this: There's LUKS on low level - on SSDs and HDDs, on top of that is LVM, where HDDs use cache residing on SSD - the standard lvmcache(7) approach.
