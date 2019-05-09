From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firejail drops OpenGL support
Date: Thu, 09 May 2019 01:37:53 +0000
Message-ID: <55191.c490710342@nixpkgs.nixlore.dev>
In-Reply-To: <55191@nixpkgs.nixlore.dev>
References: <55191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55191#issuecomment-490710342
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing in LD_LIBRARY_PATH seems to work around the problem as indicated by OP here https://github.com/netblue30/firejail/issues/2351

Workarounds:

glxgears:
```sh
$ firejail --env=LD_LIBRARY_PATH="$LD_LIBRARY_PATH" glxgears
```
And firefox in wrappedBinaries:

```nix
{
  programs.firejail.wrappedBinaries.firefox = "--env=LD_LIBRARY_PATH=\\$LD_LIBRARY_PATH ${lib.getBin pkgs.firefox}/bin/firefox";
}
```
