From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use NIX_SSL_CERT_FILE for crypto/x509
Date: Sun, 19 Mar 2017 17:59:02 +0000
Message-ID: <24058.r27754426@nixpkgs.nixlore.dev>
In-Reply-To: <24058@nixpkgs.nixlore.dev>
References: <24058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24058#pullrequestreview-27754426
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This will fix the segfaults on Darwin but is really a workaround.

As a general rule, programs should read from the host's CA. Otherwise it's not possible for users to set their own certificate chains for internal networks.

Reviewed-by: zimbatm <zimbatm@users.noreply.github.com>
