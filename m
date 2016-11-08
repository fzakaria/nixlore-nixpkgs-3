From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-uutf: 0.9.3 -> 0.9.4
Date: Tue, 08 Nov 2016 08:57:24 +0000
Message-ID: <20169.c259080809@nixpkgs.nixlore.dev>
In-Reply-To: <20169@nixpkgs.nixlore.dev>
References: <20169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20169#issuecomment-259080809
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl I removed it, seems to break nothing.

I seem to have had a misconception: I thought that `ocamlPackages` generally needed their runtime dependencies propagated for some reason. I even had an instance where I remove `sexplib` from the `propagatedBuildInputs` of `cstruct`. While `cstruct` was building fine, `nocrypto` failed, complaining, it was missing `sexplib` for **`cstruct`**.
