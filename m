From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Export & Compare NixOS configurations.
Date: Fri, 05 Jun 2020 11:25:48 +0000
Message-ID: <7092.c639423045@nixpkgs.nixlore.dev>
In-Reply-To: <7092@nixpkgs.nixlore.dev>
References: <7092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7092#issuecomment-639423045
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the export part would be a first step.
Right now I use:
```nix
  system.extraSystemBuilderCmds = ''
    ln -s ${./.} $out/full-config
  '';
```
because the last time I checked,
```nix
system.copySystemConfiguration = true;
```
only copies one file, not any imports it uses.

It would be nice if all the files that are imported, but not other ones, would be copied by this option.
