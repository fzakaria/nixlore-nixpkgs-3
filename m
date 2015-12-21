From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb build failed on darwin
Date: Mon, 21 Dec 2015 20:16:16 +0000
Message-ID: <11863.c166406827@nixpkgs.nixlore.dev>
In-Reply-To: <11863@nixpkgs.nixlore.dev>
References: <11863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11863#issuecomment-166406827
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I missed that. This looks like the actual piece that matters:

```
ld: framework not found CoreServices
clang-3.6: error: linker command failed with exit code 1 (use -v to see invocation)
sql/CMakeFiles/mysqld.dir/build.make:117: recipe for target 'sql/mysqld' failed
```

cc @pikajude @gridaphobe and other darwin folks
