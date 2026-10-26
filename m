From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refresh the font cache after a `nixos-rebuild switch`
Date: Mon, 26 Oct 2026 11:24:05 +0000
Message-ID: <57780.c6414823625@nixpkgs.nixlore.dev>
In-Reply-To: <57780@nixpkgs.nixlore.dev>
References: <57780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57780#issuecomment-6414823625
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would be an acceptable solution? Asking both users and maintainers. Some options:

- Do nothing, expecting users to `fc-cache -rf` manually after switching configuration. Not good, unexpected lack of behaviour, as seen above.
- At the opposite end, always run `fc-cache -rf`automatically as part of switching configuration. Also not good, as `fc-cache` might not even be on the system.
- [Add an option to run this automatically.](https://github.com/NixOS/nixpkgs/issues/57780#issuecomment-2563906583) Better than the options above, but shouldn't be necessary, and could easily be missed because users expect things to just work.
- If `fonts.fontconfig.enable = true`, run `fc-cache -rf` automatically as part of switching configuration. I'm not familiar with the activation script _or_ Fontconfig internals, but _is there any reason why this could produce unwanted behaviour_ (other than the unavoidable "any change, no matter how small, will break _someone's_ setup")?
