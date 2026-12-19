From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dux-edit: init at 2.2.1
Date: Sat, 19 Dec 2026 16:15:17 +0000
Message-ID: <604582.rc4988740752@nixpkgs.nixlore.dev>
In-Reply-To: <604582.rc4987701224@nixpkgs.nixlore.dev>
References: <604582@nixpkgs.nixlore.dev> <604582.rc4987701224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604582#discussion_r4988740752
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219161517.-2Wx1cZi1Gb3WBZgIW3votv4gsLPmbTTR1VO9W1hMek@z>

> diff --git a/nixos/modules/programs/dux-edit.nix b/nixos/modules/programs/dux-edit.nix

The main purpose of the module is to provide the necessary Polkit integration for opening and saving files as an administrator.

Since NixOS 26.11, `security.polkit.enablePkexecWrapper` is opt-in. Installing `dux-edit` through `environment.systemPackages` alone doesn't guarantee that this functionality will work.
