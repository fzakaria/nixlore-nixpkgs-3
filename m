From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flask: 0.10.1 -> 0.11.1
Date: Mon, 21 Nov 2016 19:14:51 +0000
Message-ID: <20590.c262037282@nixpkgs.nixlore.dev>
In-Reply-To: <20590@nixpkgs.nixlore.dev>
References: <20590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20590#issuecomment-262037282
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually, we have 2 options:

- Check if the broken package have an update available that would work with the updated dependency
- Introduce a new attribute in the package set pinning the currently working vresion (`flask_0_10_1`), use that as dependency for the broken derivation and update the main attribute (`flask`). This can be used until the broken package have an update that can follow upstream flask.
