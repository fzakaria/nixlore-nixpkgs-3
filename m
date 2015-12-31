From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb build failed on darwin
Date: Thu, 31 Dec 2015 16:21:53 +0000
Message-ID: <11863.c168216221@nixpkgs.nixlore.dev>
In-Reply-To: <11863@nixpkgs.nixlore.dev>
References: <11863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11863#issuecomment-168216221
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak I just fixed the `lz4` build on Darwin last night, but you'll need to switch to master or wait. 

Also, on Darwin last night:

```
$ git rev-parse HEAD
1b7c1fb382f5b73b654654b9db470852acb1f17d
$ nix-build -A mariadb
/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9
```

Are you running it in the sandbox? I'm not, so perhaps that circumvented the `CoreServices` issue for me?
