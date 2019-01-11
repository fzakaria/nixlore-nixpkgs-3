From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.12.6 -> 2.13.1
Date: Fri, 11 Jan 2019 03:17:33 +0000
Message-ID: <53759.c453362423@nixpkgs.nixlore.dev>
In-Reply-To: <53759@nixpkgs.nixlore.dev>
References: <53759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53759#issuecomment-453362423
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. I've had some problems trying to use Nix app that depends on fontconfig 2.12.6 on Arch host with fontconfig 2.13.1

errors from strace:
```
3651   │ access("/etc/fonts/fonts.conf", R_OK)   = 0
3652   │ stat("/etc/fonts/fonts.conf", {st_mode=S_IFREG|0644, st_size=2565, ...}) = 0
3653   │ openat(AT_FDCWD, "/etc/fonts/fonts.conf", O_RDONLY|O_CLOEXEC) = 7
3654   │ read(7, "<?xml version=\"1.0\"?>\n<!DOCTYPE "..., 8192) = 2565
3655   │ read(7, "", 8192)                       = 0
3656   │ close(7)                                = 0
3657   │ getrandom("\xec\x48\xb3\x7c\x90\x24\x2a\x51", 8, GRND_NONBLOCK) = 8
3658   │ write(2, "Fontconfig warning: \"/etc/fonts/"..., 53Fontconfig warning: "/etc/fonts/fonts.conf", line 5: ) = 53
3659   │ write(2, "unknown element \"its:rules\"", 27unknown element "its:rules") = 27
3660   │ write(2, "\n", 1
3661   │ )                       = 1
3662   │ write(2, "Fontconfig warning: \"/etc/fonts/"..., 53Fontconfig warning: "/etc/fonts/fonts.conf", line 6: ) = 53
3663   │ write(2, "unknown element \"its:translateRu"..., 35unknown element "its:translateRule") = 35
3664   │ write(2, "\n", 1
3665   │ )                       = 1
3666   │ write(2, "Fontconfig error: \"/etc/fonts/fo"..., 51Fontconfig error: "/etc/fonts/fonts.conf", line 6: ) = 51
3667   │ write(2, "invalid attribute 'translate'", 29invalid attribute 'translate') = 29
3668   │ write(2, "\n", 1
3669   │ )                       = 1
3670   │ write(2, "Fontconfig error: \"/etc/fonts/fo"..., 51Fontconfig error: "/etc/fonts/fonts.conf", line 6: ) = 51
3671   │ write(2, "invalid attribute 'selector'", 28invalid attribute 'selector') = 28
3672   │ write(2, "\n", 1
3673   │ )                       = 1
3674   │ write(2, "Fontconfig error: \"/etc/fonts/fo"..., 51Fontconfig error: "/etc/fonts/fonts.conf", line 7: ) = 51
3675   │ write(2, "invalid attribute 'xmlns:its'", 29invalid attribute 'xmlns:its') = 29
3676   │ write(2, "\n", 1
3677   │ )                       = 1
3678   │ write(2, "Fontconfig error: \"/etc/fonts/fo"..., 51Fontconfig error: "/etc/fonts/fonts.conf", line 7: ) = 51
3679   │ write(2, "invalid attribute 'version'", 27invalid attribute 'version') = 27
3680   │ write(2, "\n", 1
3681   │ )                       = 1
3682   │ write(2, "Fontconfig warning: \"/etc/fonts/"..., 53Fontconfig warning: "/etc/fonts/fonts.conf", line 9: ) = 53
3683   │ write(2, "unknown element \"description\"", 29unknown element "description") = 29
3684   │ write(2, "\n", 1
3685   │ ) 
```
I'm not sure what kind of incompatibility it is, but _perhaps_ upgrading is not just a version bump.
