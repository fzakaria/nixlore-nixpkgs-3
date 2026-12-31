From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Thu, 31 Dec 2026 02:54:01 +0000
Message-ID: <582923.rc5105507728@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc5104609974@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc5104609974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r5105507728
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/hassette/package.nix b/pkgs/servers/home-assistant/custom-components/hassette/package.nix

The manifest pins the client because Home Assistant installs requirements directly; in nixpkgs the component resolves against the package set, which ships 0.70.0 (the same release as hassette 0.70.0). The integration works with the newer client—the full suite passes, with only the manifest-pin equality test disabled—so I kept the newer client rather than carrying a second 0.68.0 client solely for the integration. I expanded the comment to spell this out.
