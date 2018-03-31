From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to start kde
Date: Sat, 31 Mar 2018 16:41:05 +0000
Message-ID: <37720.c377706041@nixpkgs.nixlore.dev>
In-Reply-To: <37720@nixpkgs.nixlore.dev>
References: <37720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37720#issuecomment-377706041
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Running a radeon card, I have a similar problem with sddm, which seemed to also be caused by 

`Cannot mix incompatible Qt library (version 0x50a00) with this library (version 0x50a01)`, but I do not know the exact versions of the libraries involved. 

I do not have this problem when I rolled back to a previously working generation. 

This happened when I did:

```
nixos-rebuild switch -I nixpkgs=http://nixos.org/channels/nixos-17.09/nixexprs.tar.xz
```

The error message should mention the file locations of the libraries involved too.

My nix-info output as a result of building like that doesn't return the correct answer. How to configure it such that it does return the configuration of the system and the right channel used for the system?
