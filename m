From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aria2-next: init at 3.1.5
Date: Fri, 13 Nov 2026 13:01:48 +0000
Message-ID: <548401.rc4563572413@nixpkgs.nixlore.dev>
In-Reply-To: <548401.patch.92c5105d2acb@nixpkgs.nixlore.dev>
References: <548401@nixpkgs.nixlore.dev> <548401.patch.92c5105d2acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548401#discussion_r4563572413
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113130148.jYdoB0ee0aUbwUUdULOsz8r2w9l2eliwHTwoSpF9W74@z>

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -294,6 +294,7 @@ in
>    appliance-repart-image = runTest ./appliance-repart-image.nix;
>    appliance-repart-image-verity-store = runTest ./appliance-repart-image-verity-store.nix;
>    aria2 = runTest ./aria2.nix;
> +  aria2-next = runTest ./aria2-next.nix;

I thought we can use the same test for both aria2 and aria2-next since they are supposed to be api compatible, so maybe extend the aria2 test with your additional cases and make the program a parameter
