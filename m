From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-client: create symlinks for libmariadb
Date: Thu, 10 Oct 2019 09:37:03 +0000
Message-ID: <70879.c540486952@nixpkgs.nixlore.dev>
In-Reply-To: <70879@nixpkgs.nixlore.dev>
References: <70879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70879#issuecomment-540486952
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That patch appears to work and passes `nix-review`.

After building with that patch (and #70841), this is my `lib/`:

```
$ ls -lhF /nix/store/p1agfqxri38jaq38yijxgc6h4sk7y40a-mariadb-client-10.3.18/lib/                                                                                                          
total 528
-r-xr-xr-x  1 root  wheel   261K Jan  1  1970 libmariadb.3.dylib*
lrwxr-xr-x  1 root  wheel    18B Jan  1  1970 libmariadb.dylib@ -> libmariadb.3.dylib
lrwxr-xr-x  1 root  wheel    18B Jan  1  1970 libmysqlclient.dylib@ -> libmariadb.3.dylib
lrwxr-xr-x  1 root  wheel    18B Jan  1  1970 libmysqlclient_r.dylib@ -> libmariadb.3.dylib
dr-xr-xr-x  3 root  wheel    96B Jan  1  1970 mysql/
```

Compared to with my patch:

```
$ ls -lhF /nix/store/g33dklngpahpqchwj37scsshn3zql11k-mariadb-client-10.3.18/lib/                                                                                         
total 528
lrwxr-xr-x  1 root  wheel    20B Jan  1  1970 libmariadb.dylib@ -> libmysqlclient.dylib
-r-xr-xr-x  1 root  wheel   261K Jan  1  1970 libmysqlclient.dylib*
lrwxr-xr-x  1 root  wheel    20B Jan  1  1970 libmysqlclient_r.dylib@ -> libmysqlclient.dylib
dr-xr-xr-x  3 root  wheel    96B Jan  1  1970 mysql/
```

Let's go with yours. :)
