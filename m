From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting definitions for programs.ssh.askPassword in plasma5 and seahorse
Date: Fri, 20 Dec 2019 17:26:15 +0000
Message-ID: <75867.c568009391@nixpkgs.nixlore.dev>
In-Reply-To: <75867@nixpkgs.nixlore.dev>
References: <75867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75867#issuecomment-568009391
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, I thought `mkDefault` would take care of that, but apparently not. Is the only way to fix things like these to hardcode a specific priority @worldofpeace?

In the instance of multiple declarations of `programs.ssh.askPassword`, I think it should just null itself out. There's no value that can be appropriately determined.

Edit: when I mean **should**, that's how it should behave when fixed.
