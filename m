From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [RFC] Add lifecycle stages to nixpkgs
Date: Tue, 24 Jan 2017 15:33:55 +0000
Message-ID: <22096.c274838017@nixpkgs.nixlore.dev>
In-Reply-To: <22096@nixpkgs.nixlore.dev>
References: <22096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096#issuecomment-274838017
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked into the `assertion` / `warning` mechanism in the module system. It suffers from the same problem as using `builtins.trace` itself; the warning is completely hidden by the build output that comes after this.

![image](https://cloud.githubusercontent.com/assets/99988/22253693/db7eb1c2-e252-11e6-9d93-01904667209a.png)


(which is followed by many pages of build output)

I do like the suggestion to put it in the nixos module system. 
What about putting it in `nixos/modules/misc/version.nix`?
