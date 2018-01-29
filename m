From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrome-gnome-shell doesn't work in 17.09
Date: Mon, 29 Jan 2018 18:18:48 +0000
Message-ID: <34184.c361336911@nixpkgs.nixlore.dev>
In-Reply-To: <34184@nixpkgs.nixlore.dev>
References: <34184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34184#issuecomment-361336911
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The setting of `unstable` in the `let` statement should be enough to fix the undefined variable errors. Adding the module to imports should work too – it merges the listed modules (including the hardware configuration) into your configuration.nix. `chrome-gnome-shell.nix` is a module not a package. The error you see now is caused by the module where the enable attribute is defined not being imported.
