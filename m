From: "paolobarbolini" <paolobarbolini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.37.5 -> 1.38.0
Date: Sun, 20 Dec 2026 21:34:14 +0000
Message-ID: <605225.c7894986467@nixpkgs.nixlore.dev>
In-Reply-To: <605225@nixpkgs.nixlore.dev>
References: <605225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605225#issuecomment-7894986467
X-GitHub-Login: paolobarbolini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220213414.bmAJL7WQ7KwJjmhPCld-Z4ixF6iHPWorrNFrA9VoAVU@z>

I was playing around with upgrading vaultwarden myself. Two pieces of feedback:

1. vaultwarden 1.38.0 switches from ring to aws-lc, so aws-lc needs to be added to `buildInputs`. EDIT: I haven't tried yet, but it should now be possible to drop openssl
2. the Upgrade Notes section of their changelog also mentions a change to `ENFORCE_SINGLE_ORG_WITH_RESET_PW_POLICY`, which maybe should go into the nixpkgs release notes.
