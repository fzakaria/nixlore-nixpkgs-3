From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cacert` package does not provide the CAcert root certificate
Date: Wed, 05 Feb 2014 21:42:20 +0000
Message-ID: <1429.c34252200@nixpkgs.nixlore.dev>
In-Reply-To: <1429@nixpkgs.nixlore.dev>
References: <1429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1429#issuecomment-34252200
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The certificates are automatically extracted from the Firefox source tree (http://mxr.mozilla.org/mozilla-central/source/security/nss/lib/ckfw/builtins/certdata.txt?raw=1) using the mk-ca-bundle.pl utility in the curl source tree.

Right, that's the problem: Mozilla does not endorse CAcert. However, various Linux distributions do (among them Debian, cf. http://wiki.cacert.org/InclusionStatus). Not shipping it results in untrusted certificate warnings on sites such as https://www.ccc.de/. I am willing to produce a patch if nixpkgs is OK with shipping the CAcert root certificate.
