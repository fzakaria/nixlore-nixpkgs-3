From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] CD/DVD writing improvements
Date: Thu, 21 Apr 2016 15:43:46 +0000
Message-ID: <14871.c212979544@nixpkgs.nixlore.dev>
In-Reply-To: <14871@nixpkgs.nixlore.dev>
References: <14871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14871#issuecomment-212979544
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, do we really want to add more "contextual" stuff via `systemPackages`? I'd rather we build the underlying tool in an agnostic manner, then wrap it with something that provides either `cdrtools` or `cdrkit` based on the user's choice.
