From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: Patch CVE-2016-8858
Date: Thu, 20 Oct 2016 19:34:00 +0000
Message-ID: <19730.c255205555@nixpkgs.nixlore.dev>
In-Reply-To: <19730@nixpkgs.nixlore.dev>
References: <19730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19730#issuecomment-255205555
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and tested as working (started ssh sessions) with all currently working combinations of `linkOpenssl`, `withKerberos`, and `withGssapiPatches`. (`hpnSupport` is broken.) Exemptions:
- `withGssapiPatches` requires `withKerberos`, so didn't test GSSAPI w/o Kerberos
- `linkOpenssl` and `withGssapiPatches` don't work together (before or after this patch)
