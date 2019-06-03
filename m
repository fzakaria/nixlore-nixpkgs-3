From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Mon, 03 Jun 2019 09:29:11 +0000
Message-ID: <57947.c498183184@nixpkgs.nixlore.dev>
In-Reply-To: <57947@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#issuecomment-498183184
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way we can leave this as a fixed output derivation?

@veprbl suggested a way to do this (see his comment above). Personally I'm not convinced it's worth the effort. If I understand correctly, the fixed output derivation avoids rebuilding the package if some of the dependencies (rpmextract or undmg) changes. But my impression is that the MKL itself is updated much more often that its dependencies. Since you need to rebuild the package at each MKL update anyway, I'm not sure that the fixed output makes much of a difference.
