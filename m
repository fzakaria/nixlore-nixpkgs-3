From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors with hashes for Node packages
Date: Mon, 23 Jul 2018 09:14:00 +0000
Message-ID: <44002.c406992620@nixpkgs.nixlore.dev>
In-Reply-To: <44002@nixpkgs.nixlore.dev>
References: <44002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44002#issuecomment-406992620
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ariutta This happens because node2nix 1.6.0 generates sha512 hashes in base64 format. Nix 2.0 and higher support base64 hashes, but it's not supported by any Nix 1.11.x versions.

You must either upgrade Nix to 2.0 or downgrade node2nix to 1.5.3.
