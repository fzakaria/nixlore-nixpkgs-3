From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FR: Nextcloud: add more configurable options
Date: Sat, 06 Jun 2020 19:19:57 +0000
Message-ID: <52764.c640106393@nixpkgs.nixlore.dev>
In-Reply-To: <52764@nixpkgs.nixlore.dev>
References: <52764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52764#issuecomment-640106393
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue regarding being able to use it with different servers in front is probably best covered in https://github.com/NixOS/nixpkgs/issues/22067, as it's not nextcloud-specific at all.

The part of "initially migrating over" was mostly about the configurable system user and data directory location:
I don't think there's that many valid usecases of explicitly needing to configure this differently when creating a new instance - and existing installations can just be chowned and data be moved/mounted to the default location - which is probably simpler than increasing complexity in the module (and maybe a reason why no-one else did implement this so far).
If you have a different opinion, it's probably best to create a new issue/PR specific to that.
