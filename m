From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson: Consider switching builder to backend-agnostic compile command
Date: Mon, 27 Apr 2020 16:57:23 +0000
Message-ID: <85441.c620108941@nixpkgs.nixlore.dev>
In-Reply-To: <85441@nixpkgs.nixlore.dev>
References: <85441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85441#issuecomment-620108941
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, with `meson`, `ninja test` already just calls `meson test` but does not allow passing it extra arguments – so I am leaning slightly towards using the `meson test` directly.

But Matthew is right that if we add more phases for testing, they will step on their toes.
