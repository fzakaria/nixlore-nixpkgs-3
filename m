From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-only packages in nixpkgs
Date: Thu, 25 Feb 2016 17:28:08 +0000
Message-ID: <13402.c188891923@nixpkgs.nixlore.dev>
In-Reply-To: <13402@nixpkgs.nixlore.dev>
References: <13402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13402#issuecomment-188891923
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. Giving this some more thought I'm not sure if this is the right move. Is there really a reason why such a package will only be useful on NixOS? From a non-technical viewpoint, what makes a service like gitlab different from the standard helloworld is that it needs some extra configuration to work properly and thus may not meaningfully be installed as an ad-hoc via `nix-env -i`. I guess raising an error for trying to install a package which expects additional arguments (the configuration) might be more straightforward than making said package nixOS specific.
