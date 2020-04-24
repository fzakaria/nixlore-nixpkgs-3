From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dnscrypt-wrapper: use dnscrypt-proxy1
Date: Fri, 24 Apr 2020 06:45:08 +0000
Message-ID: <85900.c618833761@nixpkgs.nixlore.dev>
In-Reply-To: <85900@nixpkgs.nixlore.dev>
References: <85900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85900#issuecomment-618833761
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems it's only used for key rotation; would it be difficult to port this to using dnscrypt-proxy2 instead?

That's correct: it's only used to make a connection to localhost so I can't think of any security issue.

Unfortunately yes, It's no possibile to use dnscrypt-proxy2 because the function is simply not implemented. It was added at some [point](https://github.com/DNSCrypt/dnscrypt-proxy/issues/185) but reverted soon [after](https://github.com/DNSCrypt/dnscrypt-proxy/commit/519af2e5323d739b26555ff076f19a4b4c290a0a#diff-882438215b589ae5bb3f1b4ab0f2f512). Apparently the author doesn't care about dnscrypt that much anymore.

If you are worried about users picking this up over v2 I guess I could move the attribute out of all-packages.nix.
