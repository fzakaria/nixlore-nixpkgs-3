From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] improve networking: Allow to set options in resolv.conf.
Date: Sat, 28 May 2016 11:58:23 +0000
Message-ID: <11372.c222304924@nixpkgs.nixlore.dev>
In-Reply-To: <11372@nixpkgs.nixlore.dev>
References: <11372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11372#issuecomment-222304924
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have implemented @peti's suggestion at https://github.com/joachifm/nixpkgs/commits/pr-11372; I'm a little unsure whether

``` nix
{
  networking.resolvconfOptions = [ "ndots:1" "rotate" ];
}
```

is really that much better than

``` nix
{
  networking.extraResolvconfConf = ''
    resolv_conf_options+=' ndots:1 rotate'
  '';
}
```

though ... Thoughts?
