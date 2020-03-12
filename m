From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix upgrade path from 19.09 to 20.03
Date: Thu, 12 Mar 2020 00:16:57 +0000
Message-ID: <82353.c597943252@nixpkgs.nixlore.dev>
In-Reply-To: <82353@nixpkgs.nixlore.dev>
References: <82353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82353#issuecomment-597943252
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 does it make sense to just call the packages by their version number? We could default anything with an old `stateVersion` to `nextcloud17` like you suggested, and maybe add a `warnings` to encourage users to change `.package` to `nextcloud18` **after** upgrading to `nextcloud17`? If we entirely remove the `nextcloud` package and only provide `nextcloudXX`, keeping `warnings` (based on `.package`) up to date I think that might be less confusing. :thinking:
