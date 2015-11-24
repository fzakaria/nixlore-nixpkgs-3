From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A question about kernel module configs and it not being found on Live CD
Date: Tue, 24 Nov 2015 09:30:46 +0000
Message-ID: <10912.c159206978@nixpkgs.nixlore.dev>
In-Reply-To: <10912@nixpkgs.nixlore.dev>
References: <10912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10912#issuecomment-159206978
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it would appear that the `configs` module only exists if `CONFIG_IKCONFIG=m`. Since we always set it to `y` in `common-config.nix`, it could be removed from `boot.kernelModules`.
