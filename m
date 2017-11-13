From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: init at 1.8
Date: Mon, 13 Nov 2017 01:42:14 +0000
Message-ID: <26920.c343787947@nixpkgs.nixlore.dev>
In-Reply-To: <26920@nixpkgs.nixlore.dev>
References: <26920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26920#issuecomment-343787947
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs The attribute
``` nix
postFetch = "$unpackCmd $downloadedFile && rm -r ${name}/testdir";
```
in `src` is not working. It is giving the following error:
```
 /nix/store/bl48w7h24n6379fa200yv60n4pwynd9c-stdenv/setup: line 69: /tmp/nix-build-jdupes-v1.8-src.drv-14/file: Permission denied
```

It seems that `$unpackCmd` is expanding to the empty string. What I am missing here?
