From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS and changing nameservers in configuration.nix
Date: Mon, 16 Mar 2015 13:31:59 +0000
Message-ID: <6830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6830
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had an issue where I changed my configuration.nix to point at different nameservers (that resolved things that are not otherwise available) and also made some config changes in services to use those nameservers. That failed saying that it couldn't resolve my new names. I can probably make my particular service happen after the nameserver updates, but it seems in general like changing DNS settings should happen as early as possible in the update process, because everything else assumes it can resolve names properly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6830
