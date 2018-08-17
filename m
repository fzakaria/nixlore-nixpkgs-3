From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Fri, 17 Aug 2018 17:25:49 +0000
Message-ID: <43133.c413934249@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#issuecomment-413934249
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just got to writing that after some tests in elementary. 
Apparently [this](https://github.com/NixOS/nixpkgs/pull/43133/commits/ab856f69559f11cf465f0467b17cd74c4ba66081#diff-aaacbc3968e51dbb505745e9559b740eR16) is not enough for it to see the plugins and I have to set

`environment.variables.SSO_GPLUGINS_DIR = "${pkgs.gsignond-with-plugins}/lib/gsignond/gplugins";`

Any idea where the module would belong in the nixos/ hierarchy?
