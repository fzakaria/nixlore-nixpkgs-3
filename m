From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: expose list of additional modules
Date: Thu, 31 Jan 2019 00:12:21 +0000
Message-ID: <53897.c459163055@nixpkgs.nixlore.dev>
In-Reply-To: <53897@nixpkgs.nixlore.dev>
References: <53897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53897#issuecomment-459163055
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, this is hack. OTOH, it is backwards compatible hack.

Better solution would be to introduce `defaultModules`, which is set in `all-packages.nix`, and leave `modules` for any user overrides. However in this case we  have to add release notes, that users may suddenly get a few more modules (which may, btw, duplicate already defined. Curious, does nginx handle duplicate modules correctly?)

But, even in that scenario, having modules passthru shouldn't harm.
