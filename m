From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why dependent packages doesn't recompiling?
Date: Tue, 07 Nov 2017 13:56:46 +0000
Message-ID: <31353.c342489346@nixpkgs.nixlore.dev>
In-Reply-To: <31353@nixpkgs.nixlore.dev>
References: <31353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31353#issuecomment-342489346
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming kitty depends on glfw and glew. The problem, in that case, is that you haven't actually redefined the packages that kitty depends on, but only installed a couple of entirely separate versions of them.

Please see [section 6.1.1 of the manual](https://nixos.org/nixos/manual/#sec-customising-packages) which explicitly addresses this; particularly the paragraph beginning with: "The overrides shown above are not global. They do not affect the original package; other packages in Nixpkgs continue to depend on the original rather than the customised package."
