From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME cert renewal overwrites ownership for other certs, breaking services
Date: Wed, 10 May 2017 03:28:45 +0000
Message-ID: <25182.c300363724@nixpkgs.nixlore.dev>
In-Reply-To: <25182@nixpkgs.nixlore.dev>
References: <25182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25182#issuecomment-300363724
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root problem of the race condition I mentioned is that the acme-challenge directory could be owned by another user/group if these are changed in `security.acme.certs.*.user` while another simp_le instance wants to write a file into it. We're using this to make the certs and keys available for other TLS-enabled services and use the nginx vhost mechanism only to provide the verification for Let's Encrypt.
