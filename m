From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to set LoaderSystemToken EFI variable: Invalid argument
Date: Thu, 19 Dec 2019 04:51:03 +0000
Message-ID: <75457.c567331668@nixpkgs.nixlore.dev>
In-Reply-To: <75457@nixpkgs.nixlore.dev>
References: <75457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75457#issuecomment-567331668
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This did not work. What did, however, was reformatting the `/boot` partition and ensuring `boot.loader.efi.canTouchEfiVariables = false;` is set. I guess it's a firmware issue on this computer. EFI boot is now working properly!
