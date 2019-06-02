From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.samba.syncPasswordsByPam broken because pam_smbpass.so doesn't exist
Date: Sun, 02 Jun 2019 19:26:26 +0000
Message-ID: <54492.c498058436@nixpkgs.nixlore.dev>
In-Reply-To: <54492@nixpkgs.nixlore.dev>
References: <54492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54492#issuecomment-498058436
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here.

The folder it was searching `pam_smbpass.so` for (`/nix/store/...-samba-4.10.4/lib/security/`) only contains `pam_winbind.so` on my system.

Additionally, querying [nix-locate](https://github.com/bennofs/nix-index) for `pam_smbpass.so` presents no results.
