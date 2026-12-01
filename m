From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: 1.10.10 -> 1.10.12
Date: Tue, 01 Dec 2026 18:47:25 +0000
Message-ID: <594509.rc4759183125@nixpkgs.nixlore.dev>
In-Reply-To: <594509.patch.b6ebdcb8c8f2@nixpkgs.nixlore.dev>
References: <594509@nixpkgs.nixlore.dev> <594509.patch.b6ebdcb8c8f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594509#discussion_r4759183125
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201184725.hXfJQzWnWBpjZBwX30k1oYxcPXlSJHyjBatcl5E2YA4@z>

> diff --git a/pkgs/by-name/bi/bisq1/package.nix b/pkgs/by-name/bi/bisq1/package.nix
> @@ -103,9 +109,25 @@ let
>      };
>    };
>  
> +  # The Tor which Bisq runs comes with the .deb; the system's tor is unused.
> +  # The Tor library starts Tor in a session of its own with setsid, which it

"Tor library" could be misunderstood as a native library, when in fact it's a Java package which bundles the Tor binary.
