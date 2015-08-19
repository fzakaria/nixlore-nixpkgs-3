From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move licenseAllowed check into the builder attribute (fixes #7541)
Date: Wed, 19 Aug 2015 21:27:46 +0000
Message-ID: <9305.c132791730@nixpkgs.nixlore.dev>
In-Reply-To: <9305@nixpkgs.nixlore.dev>
References: <9305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9305#issuecomment-132791730
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One unintended side-effect of this change is that Hydra no longer skips packages with `meta.broken = true` silently. Instead, such packages are evaluated, fail, and thus show up in the "evaluation error" section.
