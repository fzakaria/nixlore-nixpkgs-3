From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env fails any non-cache download for local build over TLS
Date: Tue, 02 May 2017 22:05:25 +0000
Message-ID: <25287.c298775184@nixpkgs.nixlore.dev>
In-Reply-To: <25287@nixpkgs.nixlore.dev>
References: <25287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25287#issuecomment-298775184
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-env seems to use the same version of libcurl as curl and nix-prefetch-url:

ldd /nix/store/lm0f0rm927pz0nc5pd7892a28zl5r16x-system-path/bin/nix-env | grep curl
        libcurl.so.4 => /nix/store/dwhy25sivf9r6hh825hz27ciqqv5h07h-curl-7.53.1/lib/libcurl.so.4 (0x00007fe025efe000)


ldd /nix/store/lm0f0rm927pz0nc5pd7892a28zl5r16x-system-path/bin/curl | grep curl
        libcurl.so.4 => /nix/store/dwhy25sivf9r6hh825hz27ciqqv5h07h-curl-7.53.1/lib/libcurl.so.4 (0x00007f3cbd9a6000)

ldd /nix/store/lm0f0rm927pz0nc5pd7892a28zl5r16x-system-path/bin/nix-prefetch-url | grep curl
        libcurl.so.4 => /nix/store/dwhy25sivf9r6hh825hz27ciqqv5h07h-curl-7.53.1/lib/libcurl.so.4 (0x00007fdc7ad34000)
