From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Python: autogenerate PyPI source data
Date: Mon, 25 Apr 2016 11:48:47 +0000
Message-ID: <14927.c214279330@nixpkgs.nixlore.dev>
In-Reply-To: <14927@nixpkgs.nixlore.dev>
References: <14927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14927#issuecomment-214279330
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this proves to be too gnarly, I was thinking of a more lightweight option, which is to introduced a new `fetchPyPI` fixed-output derivation that we can use for all our `src` attributes, without changing anything else. The fetcher would know how to figure out the correct URL and but would otherwise still produce the same tarballs as we were getting before.
