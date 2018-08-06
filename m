From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: propagate man and info to propagated-build-inputs
Date: Mon, 06 Aug 2018 10:56:04 +0000
Message-ID: <44516.c410670228@nixpkgs.nixlore.dev>
In-Reply-To: <44516@nixpkgs.nixlore.dev>
References: <44516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44516#issuecomment-410670228
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this actually work? I don't think either `environment.systemPackages` or `nix-env -i` will follow propagated build inputs.

I think you should be just able to do:
````
ln -s ${cc.man} $man
````
