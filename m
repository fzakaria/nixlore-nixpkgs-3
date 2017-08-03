From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logrotate fails to build on current master
Date: Thu, 03 Aug 2017 20:56:21 +0000
Message-ID: <27916.c320087801@nixpkgs.nixlore.dev>
In-Reply-To: <27916@nixpkgs.nixlore.dev>
References: <27916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27916#issuecomment-320087801
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second once has since been reverted for sake of MacOS's old bash in `nix-shell`. The former however can break builds with the new env-vars it defines. I left a message in that commit, but the tl;dr is try
```nix
{
  preConfigure = ''
    LD=$CC
    # or `unset LD`
  '';
}
```
