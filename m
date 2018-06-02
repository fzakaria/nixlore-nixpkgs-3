From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Add NetworkManager-sstp
Date: Sat, 02 Jun 2018 11:39:51 +0000
Message-ID: <28616.rc192557623@nixpkgs.nixlore.dev>
In-Reply-To: <28616.patch.b074e55c865a@nixpkgs.nixlore.dev>
References: <28616@nixpkgs.nixlore.dev> <28616.patch.b074e55c865a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28616#discussion_r192557623
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/sstp.nix b/pkgs/tools/networking/network-manager/sstp.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner  = "enaess";
> +    repo   = "network-manager-sstp";
> +    rev    = "${version}";
> +    sha256 = "4449b09c7debaf6b086ca020052b55beb86753ad6b22180db1b8dde824b7340d";
> +  };
> +
> +  buildInputs = [ networkmanager sstp-client ppp libsecret ]
> +    ++ stdenv.lib.optionals withGnome [ gnome3.gtk gnome3.libgnome_keyring

`libgnome-keyring` was replaced by `libsecret`.
