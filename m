From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: update 2.10.2 -> 2.11.1
Date: Thu, 09 Oct 2014 15:12:54 +0000
Message-ID: <4410.c58524357@nixpkgs.nixlore.dev>
In-Reply-To: <4410@nixpkgs.nixlore.dev>
References: <4410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4410#issuecomment-58524357
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should change the default path, because it breaks compatibility with every other system. It requires setting `FONTCONFIG_FILE` on non-NixOS systems forever going forward, and there is no correct default value for it. That's too high a price for supporting some old binaries (which can always be run by setting `FONTCONFIG_FILE`).

BTW, if fontconfig 2.11 supports the old config files, can't we generate a config file valid to both 2.10 and 2.11?
