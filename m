From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: add trust paths
Date: Sat, 25 Apr 2020 18:11:26 +0000
Message-ID: <86011.c619419607@nixpkgs.nixlore.dev>
In-Reply-To: <86011@nixpkgs.nixlore.dev>
References: <86011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86011#issuecomment-619419607
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://github.com/p11-glue/p11-kit/commit/86e60637394340ef2fa3b3db6b451dac1d73052b#diff-12a43abb03c895e114c577296c24a7c5, https://github.com/p11-glue/p11-kit/commit/0e75a5ba8261955d4d75a38a528f79ff4edd5c21 and https://github.com/p11-glue/p11-kit/blob/e2170b295992cb7fdf115227a78028ac3780619f/trust/module.c#L407, it seems to me that the trust paths are only used as fallback when `--paths` flag is not used and when they are empty no token is created. For that reason adding a path should not cause any regressions.

We can leave the other distros for some other time since they had been always broken.
