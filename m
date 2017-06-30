From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxappearance unable to save gtk2 settings
Date: Fri, 30 Jun 2017 15:40:44 +0000
Message-ID: <26909.c312301482@nixpkgs.nixlore.dev>
In-Reply-To: <26909@nixpkgs.nixlore.dev>
References: <26909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26909#issuecomment-312301482
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem like gtk2 itself cares about `$XDG_CONFIG_HOME` as far as loading its settings is concerned so saving them there wouldn't be an option.
At the same time the assumption made by lxappearance about a path prefixed with `$HOME` being writable also may not hold in presence of a folder like our `$HOME/.nix-profile`
Anyway, I will go ahead and open an upstream issue as the current behaviour seems questionable.
