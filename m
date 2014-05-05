From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Referencing a package from config.nix seems to imply a different stdenv
Date: Mon, 05 May 2014 21:01:37 +0000
Message-ID: <2530.c42239013@nixpkgs.nixlore.dev>
In-Reply-To: <2530@nixpkgs.nixlore.dev>
References: <2530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2530#issuecomment-42239013
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `pkgs` set is an argument to the `packagesOverrides` function. IMHO, the most idiomatic way to write overrides is:

```
{
  packageOverrides = pkgs: with pkgs; {
    # do stuff here 
  };
}
```
