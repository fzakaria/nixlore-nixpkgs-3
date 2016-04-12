From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unexpected binary substitution of a leaf package with binary caches disabled
Date: Tue, 12 Apr 2016 15:45:42 +0000
Message-ID: <14201.c208970376@nixpkgs.nixlore.dev>
In-Reply-To: <14201@nixpkgs.nixlore.dev>
References: <14201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14201#issuecomment-208970376
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see what's wrong. These nixos options have `type = types.listOf types.str;`, meaning lists defined on multiple places will be _concatenated_, so your defining empty list is a no-op.
