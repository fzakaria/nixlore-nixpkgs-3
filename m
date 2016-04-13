From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.tornado fails to build
Date: Wed, 13 Apr 2016 10:13:06 +0000
Message-ID: <14634.c209352701@nixpkgs.nixlore.dev>
In-Reply-To: <14634@nixpkgs.nixlore.dev>
References: <14634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14634#issuecomment-209352701
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, the nix installer doesn't setup users and groups... I haven't been able to find the instructions to do it in the nixos manual.

I adapted the instructions from [the ones specified in the Guix manual](https://www.gnu.org/software/guix/manual/html_node/Build-Environment-Setup.html#Build-Environment-Setup)

and I executed
```
 sudo (which nix-env) -I nixpkgs=/home/dario/nixpkgs -f '<nixpkgs>' -iA python35Packages.tornado --option build-use-chroot true
```
But I get the same error
