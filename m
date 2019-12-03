From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: John the Ripper binaries require AVX512BW extensions
Date: Tue, 03 Dec 2019 16:25:29 +0000
Message-ID: <74918.c561244969@nixpkgs.nixlore.dev>
In-Reply-To: <74918@nixpkgs.nixlore.dev>
References: <74918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74918#issuecomment-561244969
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it looks like one of the builders has this feature so the configure script requires it:

```
configure: Testing build host's native CPU features
checking for MMX... yes
checking for SSE2... yes
checking for SSSE3... yes
checking for SSE4.1... yes
checking for SSE4.2... yes
checking for AVX... yes
checking for XOP... no
checking for AVX2... yes
checking for AVX512F... yes
checking for AVX512BW... yes
```

It looks like we need to pass the ```--disable-native-tests``` flag.
