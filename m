From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-openvpn uid conflicts with uid standard normal user
Date: Tue, 08 Dec 2015 17:00:28 +0000
Message-ID: <11317.c162945454@nixpkgs.nixlore.dev>
In-Reply-To: <11317@nixpkgs.nixlore.dev>
References: <11317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11317#issuecomment-162945454
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe uid and gid should be made mandatory, I don't think that automatically assigning them is going to be stable when the set of users changes.

There is a check here in the code that verifies that all ids are unique, but it filters-out the nulls: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/users-groups.nix#L347-L358
