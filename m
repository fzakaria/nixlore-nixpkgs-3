From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypcap: init at 1.1.6
Date: Mon, 09 Oct 2017 16:40:03 +0000
Message-ID: <30226.rc143520139@nixpkgs.nixlore.dev>
In-Reply-To: <30226.patch.71ee4751e447@nixpkgs.nixlore.dev>
References: <30226@nixpkgs.nixlore.dev> <30226.patch.71ee4751e447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30226#discussion_r143520139
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypcap/default.nix b/pkgs/development/python-modules/pypcap/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1cx7qm0w2a91g5z8k3kmlwz0b8dkr0h8dlb64rwgyhp2laa33syi";
> +  };
> +
> +  patches = [
> +    # The default setup.py searchs for pcap.h in a static list of default
> +    # folders. So we have to add the path to libpcap in the nix-store.
> +    (pkgs.writeText "libpcap-path.patch"

and here
