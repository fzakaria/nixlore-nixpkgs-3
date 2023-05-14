From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add speechd module
Date: Sun, 14 May 2023 01:12:33 +0000
Message-ID: <39500.c1546781940@nixpkgs.nixlore.dev>
In-Reply-To: <39500@nixpkgs.nixlore.dev>
References: <39500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39500#issuecomment-1546781940
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> package seems to be doing [what I would ordinarily expect a module to be handling](https://github.com/NixOS/nixpkgs/blob/9656e85a15a0fe67847ee8cdb99a20d8df499962/pkgs/development/libraries/speechd/default.nix#L16-L23)

That is because the options affect closure size. But for the backends/modules, the dependencies get mostly pulled in through the config files so if we only substitute the paths in the NixOS module, we will be able to have narrower closure and enable module without rebuilding speechd. This was the reason I wanted this in the first place.

We could have the NixOS module just copy files from the package (similarly to what fwupd does) and then patch them to correct paths there. Most people probably will not need to customize the settings beyond what modules are installed anyway. And if they really need to, they can always use `environment.etc`.
