From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change of acme certificate from simp_le to lego breaks workflow
Date: Tue, 07 Apr 2020 12:25:06 +0000
Message-ID: <84409.c610355889@nixpkgs.nixlore.dev>
In-Reply-To: <84409@nixpkgs.nixlore.dev>
References: <84409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84409#issuecomment-610355889
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certificates are exposed in `/var/lib/acme/${name}` (with `name` being the name of the attrset, not the main domain). The certificate handling in the internal `.lego` folder is messed up, which caused certs to be overridden in there (and then copied out) IIRC.
