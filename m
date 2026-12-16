From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nori, nori-cli: init at 1.3.5
Date: Wed, 16 Dec 2026 17:16:09 +0000
Message-ID: <585652.rc4950068184@nixpkgs.nixlore.dev>
In-Reply-To: <585652.patch.9c81d9c99929@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev> <585652.patch.9c81d9c99929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652#discussion_r4950068184
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216171609.y9pO6IgikfOLh1_WUwVKFs9pYywT45xZjnRHUTrgNpA@z>

> diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix

This let in statement seems to have no reason to exist, it only gets used once and only within the same file. Instead of inheriting the version src and cargoLock sections, you can just define them within the package itself.
