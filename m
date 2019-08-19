From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: add option reloadIfchanged
Date: Mon, 19 Aug 2019 13:37:06 +0000
Message-ID: <66889.c522578981@nixpkgs.nixlore.dev>
In-Reply-To: <66889@nixpkgs.nixlore.dev>
References: <66889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66889#issuecomment-522578981
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you really need to prevent all of the samba services from restarting?

If it's just `smbd`, it should be sufficient to set
`systemd.services.samba-smbd.reloadIfChanged = true;`
in `configuration.nix`.
