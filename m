From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS setuid wrapper prevent running sudo in user namespace
Date: Sun, 26 Sep 2021 18:04:13 +0000
Message-ID: <42117.c927346155@nixpkgs.nixlore.dev>
In-Reply-To: <42117@nixpkgs.nixlore.dev>
References: <42117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42117#issuecomment-927346155
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer: Might be related:
Was bitten by this when attempting to deploy a script that used sudo alongside with its dependency using [nix-bundle](https://github.com/matthewbauer/nix-bundle). Found no way to make `sudo` available to the bundled script. Only workaround I found was to adapt my script so that `sudo` is not required (root access already available) and requiring my client to invoke the bundle using sudo (external to the bundle).
