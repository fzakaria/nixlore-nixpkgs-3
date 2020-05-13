From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skopeo: add wrapper
Date: Wed, 13 May 2020 07:48:38 +0000
Message-ID: <87659.c627812665@nixpkgs.nixlore.dev>
In-Reply-To: <87659@nixpkgs.nixlore.dev>
References: <87659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87659#issuecomment-627812665
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, Skopeo will not read the `/etc/containers/storage.conf` file anymore

I don't think that it is a good solution then. `/etc/containers/storage.conf` is used by other programs (and will probably end up being managed by the `virtualization.containers` module) and I don't think it should be ignored.

>  (as it is already the case for the default policy file).

The policy file can now be managed by the `virtualization.containers` module which presents another problem.
