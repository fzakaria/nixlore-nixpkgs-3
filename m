From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Wed, 04 Jun 2014 22:22:53 +0000
Message-ID: <2821.c45159731@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-45159731
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There can be 3 situations:
1. Mutable users true, you let the system decide UIDs and GIDs and get mutability.
2. Mutable users false, you let the system decide UIDs and GIDs and then get immutability.
3. Mutable users false, you specify the UIDs and GIDs amd you get immutability.

If you are already doing 3., then you keep doing the same thing, this suggestion doesn't change anything.

The suggestion is to have 2., so one can have flexibility such as wanting immutable users, but not wanting to specify the UIDs and GIDs.

Is this impossible? Does it conflict with what you are already doing? Is there any backwards compatibility breaks?
