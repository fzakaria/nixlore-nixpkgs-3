From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip is missing photosmart printers
Date: Fri, 18 Aug 2017 13:53:41 +0000
Message-ID: <27740.c323359889@nixpkgs.nixlore.dev>
In-Reply-To: <27740@nixpkgs.nixlore.dev>
References: <27740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27740#issuecomment-323359889
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like that idea @olejorgenb . The print drivers can then be set with something like...

`services.printing.drivers = with pkgs.printingDrivers; [ hplip splix ];`

If I'm understanding this correctly, since the set --say it's called `printingDrivers`-- would contain package references, the `services.printing.drivers` option can remain unchanged, and therefore backwards compatible. So this improvement would involve:

1. Identifying the existing printing driver packages.
2. Creating a top-level set with references to these drivers.
3. Updating the  `services.printing.drivers` option documentation.

If there's a Nix function to map over the attribute names in a set, then it would be great to either list the available drivers in the NixOS documentation, or document a Nix expression that when executed would produce such a list. Since I don't think there's a way to do that right now other than searching through all the packages for just the right keywords.
