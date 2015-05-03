From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing `nixos-rebuild switch` because of long networking.extraHosts
Date: Sun, 03 May 2015 17:30:33 +0000
Message-ID: <6276.c98512611@nixpkgs.nixlore.dev>
In-Reply-To: <6276@nixpkgs.nixlore.dev>
References: <6276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6276#issuecomment-98512611
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer we had someone with the same issue on IRC just now and got it working by setting

``` nix
{
  environment.etc."hosts".source = /path/to/your/hosts;
}
```

You lose the automatic merging with 127.0.0.1 but it should otherwise be fine. You could also make the `/path/to/your/hosts` into a derivation and construct the file yourself as you see fit.
