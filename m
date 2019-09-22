From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config: add user configuration homeMode option
Date: Sun, 22 Sep 2019 10:16:07 +0000
Message-ID: <59988.c533868004@nixpkgs.nixlore.dev>
In-Reply-To: <59988@nixpkgs.nixlore.dev>
References: <59988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59988#issuecomment-533868004
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil: Well, in my case I needed *something like this* a few times already, but `homeMode` would not reach far enough for me, because I also needed to set ACLs and permissions for `/home` itself. For that, I wrote a generic [`directories` module](https://github.com/nixcloud/nixcloud-webservices/tree/de20fb6ba47f2cf936cde311b771d0f236a0ac36/modules/core/directories) ([here](https://github.com/nixcloud/nixcloud-webservices/blob/de20fb6ba47f2cf936cde311b771d0f236a0ac36/tests/directories.nix) is an example of usage in the form of a test) a while ago for `nixcloud`, not sure however whether it makes sense to contribute to NixOS because that module is fairly complex.

In summary: So, yes, this option is better than having no way to set permissions for the user's home directory.
