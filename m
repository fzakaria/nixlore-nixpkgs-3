From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs can't resolve .local domains.
Date: Wed, 04 Apr 2018 11:26:38 +0000
Message-ID: <38420.c378567617@nixpkgs.nixlore.dev>
In-Reply-To: <38420@nixpkgs.nixlore.dev>
References: <38420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38420#issuecomment-378567617
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`.local` is provided by an nss module, on nixos we use `nscd` to give all programs access to this. On Archlinux nss modules are installed into a fixed location instead, however you could enable `nscd.service` on archlinux as well.
