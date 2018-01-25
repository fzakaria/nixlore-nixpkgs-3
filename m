From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build during evaluation
Date: Thu, 25 Jan 2018 21:55:29 +0000
Message-ID: <29774.c360613473@nixpkgs.nixlore.dev>
In-Reply-To: <29774@nixpkgs.nixlore.dev>
References: <29774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29774#issuecomment-360613473
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-instantiate nixos/tests/kubernetes/default.nix -A rbac` does it as well. The expression that imports it to the release jobset is not evaluating, though, so the kubernetes tests aren't getting run by Hydra either.
