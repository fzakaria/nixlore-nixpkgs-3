From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS setuid wrapper prevent running sudo in user namespace
Date: Sun, 02 May 2021 00:26:15 +0000
Message-ID: <42117.c830714602@nixpkgs.nixlore.dev>
In-Reply-To: <42117@nixpkgs.nixlore.dev>
References: <42117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42117#issuecomment-830714602
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bubblewrap [breaks setuid inside containers by design](https://github.com/containers/bubblewrap/blob/cc44544f8c3d1dff0868ee4658834e5ffcd59f1a/README.md#security) which is what causes the check to fail. Unfortunately, this means that even if the check were removed, the functionality that requires setuid in the first place would just fail later down the line.

The only way around this would be passing a message to a setuid binary on the host, as Flatpak does with `flatpak-spawn`.
