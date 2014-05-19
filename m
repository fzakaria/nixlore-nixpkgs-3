From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos default channel: use http instead of https
Date: Mon, 19 May 2014 09:20:32 +0000
Message-ID: <2688.c43481220@nixpkgs.nixlore.dev>
In-Reply-To: <2688@nixpkgs.nixlore.dev>
References: <2688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2688#issuecomment-43481220
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that `curl` needs a CA bundle to verify the server certificate and it takes it from env `CURL_CA_BUNDLE` which is unset when doing `sudo`. Running `curl` without `--silent` (as `nix-channel` does) is enough to see the error ;).
