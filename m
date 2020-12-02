From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Guile setup hook, use compiled files
Date: Wed, 02 Dec 2020 12:12:21 +0000
Message-ID: <88720.c737191941@nixpkgs.nixlore.dev>
In-Reply-To: <88720@nixpkgs.nixlore.dev>
References: <88720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88720#issuecomment-737191941
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @andir (I didn't realise others could force-push to my branch, I presume because it's forked from NixOS/nixpkgs and it's a pull request).

For what it's worth, the duplicate paths are a problem elsewhere so this pull request doesn't create any new problems. E.g.
```
[[ rmk35@pc-nixos-a... /pkgs/unstable ]]|$ nix-shell -p pyrex

[nix-shell:~/programming/nix/pkgs/unstable]$ echo $PYTHONPATH | tr : \\n
/nix/store/vlijrzyfhzl7s08296fjy42cn0kj50pw-python2.7-pyrex-0.9.5.1.1/lib/python2.7/site-packages
/nix/store/vfd4wghhzz4afzxgwynsnbj9xzpkib4z-python-2.7.18/lib/python2.7/site-packages
/nix/store/vlijrzyfhzl7s08296fjy42cn0kj50pw-python2.7-pyrex-0.9.5.1.1/lib/python2.7/site-packages
/nix/store/vfd4wghhzz4afzxgwynsnbj9xzpkib4z-python-2.7.18/lib/python2.7/site-packages
```
I don't know why this is but I suspect it's because of dependency graph walking and shared dependencies.
