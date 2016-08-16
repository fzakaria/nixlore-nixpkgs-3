From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS build-vm does not know virtualisation.diskSize
Date: Tue, 16 Aug 2016 10:04:42 +0000
Message-ID: <16076.c240060305@nixpkgs.nixlore.dev>
In-Reply-To: <16076@nixpkgs.nixlore.dev>
References: <16076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16076#issuecomment-240060305
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it with `export NIXOS_CONFIG=/path/to/minibug.nix`.

``` nix
# minibug.nix
{
  virtualisation.diskSize = 1024 * 1024;
}
```

@nbp, Git bisect points at 05a36304ea812cc891a1d03a497b8ee7ce3729de, which look innocuous, but the commit contains a discussion about it triggering an infinite recursion, so maybe it induces a subtle breakage ?
