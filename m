From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mysql: don't run parts of mysqld.service as root
Date: Fri, 17 May 2019 13:18:45 +0000
Message-ID: <61589.c493450407@nixpkgs.nixlore.dev>
In-Reply-To: <61589@nixpkgs.nixlore.dev>
References: <61589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61589#issuecomment-493450407
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some deeper digging into the remaining `pidDir` TODO, and noticed this was only used in the wordpress module (to wait for mysql to boot up).

As we can simply wait for the mysql socket file to appear too, I dropped pidDir, further simplifying the mysql module.

Also added release notes for both changes.
