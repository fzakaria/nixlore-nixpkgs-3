From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use `systemd-run` for `nixos-container run` again
Date: Tue, 05 May 2020 20:21:01 +0000
Message-ID: <83432.c624285009@nixpkgs.nixlore.dev>
In-Reply-To: <83432@nixpkgs.nixlore.dev>
References: <83432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83432#issuecomment-624285009
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that, as far as I know, `machinectl shell` does not propagate the return code of the executed command. This means that the error will be hidden if the container fails to switch the configuration. I'm not sure if this is something we want.

Other than that, `machinectl shell` works fine in my custom nixos containers module.
