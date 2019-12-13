From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanagerapplet: default to withGnome
Date: Fri, 13 Dec 2019 23:55:49 +0000
Message-ID: <75583.c565653570@nixpkgs.nixlore.dev>
In-Reply-To: <75583@nixpkgs.nixlore.dev>
References: <75583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75583#issuecomment-565653570
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some experimentations with commenting out and renaming things and running `nix-env -qa --json --file . --arg config '{ allowAliases = false; }'`, the only explanation is that attributes are accessed lazily, so their absence in the attrset is not noticed.
