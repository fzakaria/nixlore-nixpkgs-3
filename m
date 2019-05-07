From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Key-Value pairs in the Yabar configuration
Date: Tue, 07 May 2019 08:45:26 +0000
Message-ID: <59883.c489991611@nixpkgs.nixlore.dev>
In-Reply-To: <59883@nixpkgs.nixlore.dev>
References: <59883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59883#issuecomment-489991611
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm yeah, I vaguely remember that there were some kind of issues like this, unfortunately I don't use `yabar` anymore on my laptop.

My suggestion is to allow multiple types (e.g. `types.either types.str types.int`) for the `extra` values and add the quotes if the type is a string. The only thing I'm not so sure about is how to deal with the hex codes for colors as Nix doesn't support hex numbers on a language-level, but we can probably try to use `builtins.match` to detect a hex number.

Do you want to give this a try? The relevant file is in `./nixos/modules/programs/yabar.nix` and you could use [`nixos-build-vms`](https://www.mankier.com/8/nixos-build-vms) to test the change. Feel free to ping me if you need further assistance. If you encounter some unexpected issues then, I can also give this a try next week :)
