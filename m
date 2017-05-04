From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use NIX_SSL_CERT_FILE for crypto/x509
Date: Thu, 04 May 2017 16:34:17 +0000
Message-ID: <24058.c299239759@nixpkgs.nixlore.dev>
In-Reply-To: <24058@nixpkgs.nixlore.dev>
References: <24058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24058#issuecomment-299239759
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue today.  If you have an older Nix installation (like I did) which defines `SSL_CERT_FILE` instead of `NIX_SSL_CERT_FILE` you need to update your profile to add:

```bash
export NIX_SSL_CERT_FILE="${SSL_CERT_FILE}"
```

... and then the segmentation fault goes away
