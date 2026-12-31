From: "Lippiece" <Lippiece@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.containers: generated registries.conf uses deprecated v1 format, incompatible with Buildah 1.44
Date: Thu, 31 Dec 2026 16:13:23 +0000
Message-ID: <541378.c8259245131@nixpkgs.nixlore.dev>
In-Reply-To: <541378@nixpkgs.nixlore.dev>
References: <541378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541378#issuecomment-8259245131
X-GitHub-Login: Lippiece
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231161323.K6zaTosr9wb5PYJ3ifyEXFafCgQ6SVjKiTGjARYLoac@z>

The "workaround" seems to be:
```nix
virtualisation.containers.registries.settings.unqualified-search-registries = ["docker.io" "quay.io"];
```
I say "workaround" because `containers.registries.settings` seems to cover this case.
