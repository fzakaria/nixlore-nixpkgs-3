From: "ayyess" <ayyess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: With mlocate normal users cannot access /var/cache
Date: Wed, 24 May 2017 11:00:00 +0000
Message-ID: <26052.c303691354@nixpkgs.nixlore.dev>
In-Reply-To: <26052@nixpkgs.nixlore.dev>
References: <26052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26052#issuecomment-303691354
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `locatedb` file should be deleted when switching between the `locate` versions as the files are not compatible. Should the system do this automatically or leave it to the user to delete files? The ownership of the `locatedb` file will be `root:root` by default but `mlocate` expects `root:mlocate`.

It also looks like `localuser = null;` should be set when mlocate is used due to the failure message:
```
... mlocate-0.26/bin/updatedb: unrecognized option '--localuser=nobody'
```
Currently a [warning is shown](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/locate.nix#L125) but it should probably be an error as it breaks the update service.
