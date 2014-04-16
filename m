From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl should try a different mirror if the original returned unexpected contents
Date: Wed, 16 Apr 2014 07:22:55 +0000
Message-ID: <2284.c40570247@nixpkgs.nixlore.dev>
In-Reply-To: <2284@nixpkgs.nixlore.dev>
References: <2284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2284#issuecomment-40570247
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 the biggest problem here is that nixos.org domain provider besides
hijacking domain, cannot provide propper error code, but rather returning
200.
On Apr 16, 2014 2:11 AM, "Ricardo M. Correia" notifications@github.com
wrote:

> fechurl is giving me this error:
> 
> building path(s) `/nix/store/ycsz1z7gdf36m36yzygdyir8z5511nr1-bitcoin-0.9.1-linux.tar.gz'
> building path(s)`/nix/store/dyxz4rkbciwr5fns88n596iq523zh9s6-options-db.xml'
> building /nix/store/dyxz4rkbciwr5fns88n596iq523zh9s6-options-db.xml
> 
> trying http://tarballs.nixos.org/sha256/3fabc1c629007b465a278525883663d41a2ba62699f2773536a8bf59ca210425
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100   797  100   797    0     0   7445      0 --:--:-- --:--:-- --:--:--  7518
> output path `/nix/store/ycsz1z7gdf36m36yzygdyir8z5511nr1-bitcoin-0.9.1-linux.tar.gz' should have sha256 hash`09844755kgx86qspgwlr4sk2n6nlccv8h9c54xd4cyq0573c3arz', instead has `14agc12izsyxmp4919g8lx1z03iq6npqyig9g3p40q2cn04rnww8'
> cannot build derivation`/nix/store/pzc02f74s9nvsflcy6jdh38vbrcci6x6-bitcoin-0.9.1.drv': 1 dependencies couldn't be built
> cannot build derivation `/nix/store/bny0qbdksrmgpfv293hfcylw1lq7z6a9-system-path.drv': 1 dependencies couldn't be built
> cannot build derivation`/nix/store/7b26bgg97zxl9x385xjb1d1s2izjlc5s-nixos-14.04pre-6b7d48d.drv': 1 dependencies couldn't be built
> error: build of `/nix/store/7b26bgg97zxl9x385xjb1d1s2izjlc5s-nixos-14.04pre-6b7d48d.drv' failed
> 
> The problem seems to be that http://tarballs.nixos.org (which is the
> hashedMirror defined in fetchurl) is claiming success, but returning
> invalid output.
> 
> When this happens, fetchurl should delete the invalid file and try
> downloading from the url that was actually defined in the derivation
> (instead of the content-hash mirror).
> 
> In fact, if any mirror returns an invalid file, fetchurl should probably
> try a different mirror instead of claiming success and causing an error
> like the above afterwards.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/2284
> .
