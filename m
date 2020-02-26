From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add EECDH+AESGCM and EDH+AESGCM SSL ciphers
Date: Wed, 26 Feb 2020 16:07:03 +0000
Message-ID: <80952.c591505916@nixpkgs.nixlore.dev>
In-Reply-To: <80952@nixpkgs.nixlore.dev>
References: <80952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80952#issuecomment-591505916
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this regression is **really** weird. It is not related to the OpenSSL version because the current ciphers won't work with nginx compiled with either libressl or OpenSSL 1.0.2. Also, I confirmed that this works on 19.09 but fails on 20.03 even though we have the same versions of nginx (1.16.1) and OpenSSL (1.1.1d) on both branches.

I'm not sure if it's worth bisecting because we should update the cipher suites anyway. I would propose to update the ciphers according to the Mozilla's Intermediate recommendations. Since we had some ciphers that are now considered weak, we should even backport this to 19.09.
