From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-l2tp: 1.2.10 -> 1.2.12
Date: Tue, 02 Apr 2019 14:54:02 +0000
Message-ID: <58704.c479034509@nixpkgs.nixlore.dev>
In-Reply-To: <58704@nixpkgs.nixlore.dev>
References: <58704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58704#issuecomment-479034509
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a note to l2tp vpn users the l2tp plugin expects a relative path to exists in ipsec.secrets else it fails.
`if (g_str_has_prefix (all_lines[i], "include ipsec.d/ipsec.nm-l2tp.secrets")) {`
one way (the only) to work around the check is to add the path to 
  `services.strongswan.secrets = [ "ipsec.d/ipsec.nm-l2tp.secrets" ];
`

but the strongswan modules only accepts absolute paths so until a proper fix upstream or in the nixos module you will have to tweak either yourself see https://github.com/nm-l2tp/NetworkManager-l2tp/issues/108
