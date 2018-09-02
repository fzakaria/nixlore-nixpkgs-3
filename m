From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: allow prestart to create directories
Date: Sun, 02 Sep 2018 09:33:26 +0000
Message-ID: <42537.c417917089@nixpkgs.nixlore.dev>
In-Reply-To: <42537@nixpkgs.nixlore.dev>
References: <42537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42537#issuecomment-417917089
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks the ownership should also be changed and mode should be 770, not 755. If it is not writable by group, then creating the group is purposeless.
