From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Spotify 1.0.96.181 -> 1.1.10.546
Date: Sun, 03 Nov 2019 11:54:18 +0000
Message-ID: <72596.c549129181@nixpkgs.nixlore.dev>
In-Reply-To: <72596@nixpkgs.nixlore.dev>
References: <72596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72596#issuecomment-549129181
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run `ldd` on the binary and grep for libcurl, we can see it is not found:
```
$ ldd /nix/store/ibj5xs7q5b6215bfydbvp4fbdayhszfj-spotify-1.1.10.546.ge08ef575-19/share/spotify/.spotify-wrapped | grep libcurl
	libcurl-gnutls.so.4 => not found
```

Oddly enough, running `nix-locate libcurl-gnutls.so.4 --top-level` does not return any results.

(On another note, `libcurl-gnutls` was already present in the previous version, so I'm not sure if that's really causing the segfault here)
