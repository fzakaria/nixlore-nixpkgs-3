From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify the nixos and nixpkgs channel structures?
Date: Mon, 04 May 2015 09:16:41 +0000
Message-ID: <7659.c98646801@nixpkgs.nixlore.dev>
In-Reply-To: <7659@nixpkgs.nixlore.dev>
References: <7659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7659#issuecomment-98646801
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation for having separate NixOS and Nixpkgs channels is:
- The NixOS channels only include Linux packages. We don't want NixOS updates to be blocked by (say) broken Darwin packages.
- Conversely, the Nixpkgs channel doesn't depend on NixOS tests, so Darwin users (and non-NixOS Linux users) still can get updates if the tests are failing.
