From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Spotify 1.0.96.181 -> 1.1.10.546
Date: Sat, 02 Nov 2019 20:41:05 +0000
Message-ID: <72596.r310787837@nixpkgs.nixlore.dev>
In-Reply-To: <72596@nixpkgs.nixlore.dev>
References: <72596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72596#pullrequestreview-310787837
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if we actually want to do the upgrade. When starting spotify from the CLI (by running `./result/bin/spotify`) it segfaults right after playing the first song:
```
./result/bin/spotify: /nix/store/dbaf5pq3lrdmwzmkdr4k60ikglvl01rv-curl-7.66.0/lib/libcurl-gnutls.so.4: no version information available (required by ./result/bin/spotify)
/nix/store/sg41pfc2xxbgnq8m9jnd07jff5wc56kw-spotify-1.1.10.546.ge08ef575-19/share/spotify/.spotify-wrapped: /nix/store/dbaf5pq3lrdmwzmkdr4k60ikglvl01rv-curl-7.66.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/sg41pfc2xxbgnq8m9jnd07jff5wc56kw-spotify-1.1.10.546.ge08ef575-19/share/spotify/.spotify-wrapped)
/proc/self/exe: /nix/store/dbaf5pq3lrdmwzmkdr4k60ikglvl01rv-curl-7.66.0/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)
[1102/213839.640465:ERROR:buffer_manager.cc(488)] [.DisplayCompositor]GL ERROR :GL_INVALID_OPERATION : glBufferData: <- error from previous GL command
[1]    26004 segmentation fault (core dumped)  ./result/bin/spotify
```
