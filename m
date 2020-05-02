From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svgwrite: update to 1.4
Date: Sat, 02 May 2020 14:15:09 +0000
Message-ID: <85763.c622960167@nixpkgs.nixlore.dev>
In-Reply-To: <85763@nixpkgs.nixlore.dev>
References: <85763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85763#issuecomment-622960167
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are bindings that are built using a different builder than `buildPython*`. The reason why they use `disabledIf` is because that's the only option. The reason `buildPython*` should not use it is because these attributes are part of the expression and thus best kept in the expression.
