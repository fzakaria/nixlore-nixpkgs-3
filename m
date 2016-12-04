From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 04 Dec 2016 22:43:07 +0000
Message-ID: <20905.rc90788517@nixpkgs.nixlore.dev>
In-Reply-To: <20905.r11303961@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.r11303961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r90788517
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
> @@ -0,0 +1,211 @@
> [...]
> +	'';
> +      };
> +
> +      endpointPublic = mkOption {
> +        type = types.str;
> +        default = "localhost";
> +        description = ''
> +          The address of the public identity endpoint.

Option name says endpoint and description says address. I'm probably biased by when I think about endpoint I have URL/URI in my mind (http://example.org:25/path, tcp://127.0.0.5), when I think of address I have in my mind IP:PORT combination, eventually DNS:PORT. Would be nice to use explain better in the description what values are allowed.
