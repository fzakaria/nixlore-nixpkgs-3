From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Figure out what to do with our uses of builtins.match before Nix 1.12 is released
Date: Fri, 03 Nov 2017 14:35:17 +0000
Message-ID: <28718.c341720925@nixpkgs.nixlore.dev>
In-Reply-To: <28718@nixpkgs.nixlore.dev>
References: <28718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28718#issuecomment-341720925
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's one difference which I noticed with non-matching capture groups:

````
$ nix-build -A nix
/nix/store/6lgqkk4cpcsi3bl2xnk5q0ylsn2vdmvj-nix-1.11.15
$ ./result/bin/nix-instantiate --eval -E 'builtins.match "(x)?(y)?" ""' 
[ ]
$ nix-build -A nixUnstable
/nix/store/h2zl1b3297gwixk26lpvzhmlcdzyl1j9-nix-1.12pre5663_c7af84ce
$ ./result/bin/nix-instantiate --eval -E 'builtins.match "(x)?(y)?" ""' 
[ null null ]
````
