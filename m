From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.19.0 -> 1.20.0
Date: Thu, 16 Mar 2017 21:44:03 +0000
Message-ID: <23944.c287200389@nixpkgs.nixlore.dev>
In-Reply-To: <23944@nixpkgs.nixlore.dev>
References: <23944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23944#issuecomment-287200389
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed entirely the `systemd` dependency. It would require splitting _libnghttp2_ and _nghttp2_ binaries into two separate derivations to be able to build `nghttpx` with systemd support.

Also removed the shebang correction in `fetch-ocsp-response` because it does not prevent this python script to run and there is no need to add a dependency to `coreutils` for that.
