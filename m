From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pass, gpg: decryption failed: No secret key
Date: Thu, 12 Dec 2019 08:12:04 +0000
Message-ID: <75551.c564897534@nixpkgs.nixlore.dev>
In-Reply-To: <75551@nixpkgs.nixlore.dev>
References: <75551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75551#issuecomment-564897534
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like gpg is unable to find `pinentry`. Could you try adding a line like this to your `~/.gnupg/gpg-agent.conf`:

    pinentry-program /nix/store/584m9sr7snb82a0421rjg0v9jgagqk26-pinentry-1.1.0/bin/pinentry

and then kill `gpg-agent` if it is running so that it reloads the config. The store path above can be obtained from `nix-build -E 'with import <nixpkgs> {}; pinentry'` and might be different for you depending on your nixpkgs version.
