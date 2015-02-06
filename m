From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tinc module fails if private key missing
Date: Fri, 06 Feb 2015 06:38:52 +0000
Message-ID: <6195.c73189457@nixpkgs.nixlore.dev>
In-Reply-To: <6195@nixpkgs.nixlore.dev>
References: <6195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6195#issuecomment-73189457
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But data.package is in the path. The tinc binary should be in the preStart
then......

On Thu, Feb 5, 2015 at 10:33 PM, James Cook notifications@github.com
wrote:

> @wkennington https://github.com/wkennington (Thanks for making a tinc
> module!)
> 
> The tinc module won't start, and gives the following error message:
> 
> Feb 05 22:13:49 angel-nixos tinc.falsifian-pre-start[1513]:
> /nix/store/44hna616h8c70lr6mcqlyjjynrvkyp5a-unit-script/bin/tinc.falsifian-pre-start:
> line 5: tinc: command not found
> 
> I am pretty sure the trouble is this line in
> /nixos/modules/services/networking/tinc.nix:
> 
> [ -f "/etc/tinc/${network}/ed25519_key.priv" ] || tinc -n ${network} generate-ed25519-keys
> 
> This should call ${data.package}/bin/tinc or something like that.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6195.
