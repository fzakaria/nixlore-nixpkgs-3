From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 11 Apr 2020 23:27:56 +0000
Message-ID: <82920.rc407122526@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc407109367@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc407109367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r407122526
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,497 @@
> [...]
> +        udp.port = 10000;
> +      };
> +      stats = {
> +        enabled = true;
> +        transports = [ { type = "muc"; } ];
> +      };
> +    };
> +  };

Yes, it would probably be ideal to have as `default` for `services.jitsi-meet.videobridge.config` but not sure how because `types.attrs` don't do merging, so there's explicit merging using `recursiveUpdate`.

In future PR I'd like to expose the XMPP servers config (`apis.xmpp-client.configs.xmppserver1`) in the module configuration, that would hopefully make a bit it less magical. Added bunch of comments for now, let me know if anything is unclear.
