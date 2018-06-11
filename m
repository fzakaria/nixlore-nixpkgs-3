From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: init
Date: Mon, 11 Jun 2018 06:54:56 +0000
Message-ID: <41762.c396140583@nixpkgs.nixlore.dev>
In-Reply-To: <41762@nixpkgs.nixlore.dev>
References: <41762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41762#issuecomment-396140583
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej It uses FUSE, which needs fusermount, which is SUID, which is not allowed in the sandbox `buildFHSUserEnv` uses. At least that's how I interpret this:

```
fusermount: /nix/store/v6l2sacryfr88yqq0pq7sia8wfgm9q31-wrapper.c:203: main: Assertion `!(st.st_mode & S_ISUID) || (st.st_uid == geteuid())' failed.

Cannot mount AppImage, please check your FUSE setup.
You might still be able to extract the contents of this AppImage
if you run it with the --appimage-extract option.
See https://github.com/AppImage/AppImageKit/wiki/FUSE
for more information
open dir error: No such file or directory
```

It can be done prettier, without a user env (by extracting into the store and patching there), but I don't see how it could be done with unextracted AppImages and without any kind of FHS env. :/
