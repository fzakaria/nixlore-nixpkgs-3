From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] packagekit: 1.1.12 -> 1.1.13
Date: Sun, 12 Jan 2020 19:34:08 +0000
Message-ID: <77498.c573449167@nixpkgs.nixlore.dev>
In-Reply-To: <77498@nixpkgs.nixlore.dev>
References: <77498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77498#issuecomment-573449167
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks interesting from the changelog
```
 - Add support for user services (Julian Andres Klode)
```

I believe that is this commit https://github.com/hughsie/PackageKit/commit/d9fe72020cb51179cefccf93e33f9cdab9ad0b37.
The configure output had this:
```
systemd system unit dir:   /nix/store/1jjkn934bfhma9yayp3pvzdpznjj87lk-packagekit-1.1.13/lib/systemd/system/
systemd user unit dir:     /nix/store/a23ym95iyzhszm4a6yj83dfcfsvjbdzj-systemd-243.3/lib/systemd/user
```

I notice in the build output with this PR there's a system unit installed but no user services.
So I suspect because the directory for the user unit dir is writable it failed silently?
We should probably set `--with-systemduserunitdir`. 
A better solution might be for them to use `--define-variable` in
```
[has_systemduserunitdir=$($PKG_CONFIG --variable=systemduserunitdir systemd)])
```
