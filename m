From: "mael-queau" <mael-queau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Tue, 22 Dec 2026 15:41:39 +0000
Message-ID: <604293.rc5019738377@nixpkgs.nixlore.dev>
In-Reply-To: <604293.rc5014118142@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev> <604293.rc5014118142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#discussion_r5019738377
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222154139.pJ7MN0HnOpMYgrByFy1-1hRSVIReUlwpf6KBNL0x1sk@z>

> diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
> @@ -16,41 +33,39 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> -  doCheck = true;
>    # ice_socket_uses_the_shared_udp_port binds a UDP socket on 127.0.0.1
>    __darwinAllowLocalNetworking = true;
>  
>    env = {
> -    # reduce peak RAM usage during the build
>      CARGO_PROFILE_RELEASE_LTO = "thin";

I detailed my reasoning in my response to your other comment, but I have no issue either putting them back in, or leaving them out. The one thing I would do if you want them back in is making their purpose clearer, since as I mentioned they appeared to me as being required to be there for the `nixpkgs` build process or something similar, so maybe making it clearer that they were added to try and explain variables that were already there in the source `flake.nix` would be beneficial? Or maybe keeping in a single comment explaining that they were directly taking from there? I'm fine either way,
