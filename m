From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.09] X-Server fails to start since latest update
Date: Sun, 10 Mar 2019 13:56:29 +0000
Message-ID: <56904.c471308427@nixpkgs.nixlore.dev>
In-Reply-To: <56904@nixpkgs.nixlore.dev>
References: <56904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56904#issuecomment-471308427
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, maybe that was the issue. `configDir` is set to `/home/m/config`, but if that is joined onto a nix path it might end up being `/nix/store/somehash-foo/home/m/config`, ... Maybe putting the config into the store in this step would be the right thing to do here.
