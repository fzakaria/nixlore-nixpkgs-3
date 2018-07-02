From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moka-icon-theme: 5.3.6 -> 5.4.0, faba-icon-theme: 2016-09-13 -> 4.3
Date: Mon, 02 Jul 2018 20:13:18 +0000
Message-ID: <42308.c401919988@nixpkgs.nixlore.dev>
In-Reply-To: <42308@nixpkgs.nixlore.dev>
References: <42308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42308#issuecomment-401919988
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you determine that sandbox is working?

I have used `nix-build --option sandbox true` in the command line without being the `root` user. I have just found that this does not work unless the user is a trusted user.

After appropriately setting the user (which is in the `wheel` group) as a trusted user by adding `nix.trustedUsers = [ "root" "@wheel" ]` to `configuration.nix` in NixOS, and patching, it works.
