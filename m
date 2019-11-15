From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwt_ppx: fix dependency propagation
Date: Fri, 15 Nov 2019 07:31:48 +0000
Message-ID: <73401.c554247722@nixpkgs.nixlore.dev>
In-Reply-To: <73401@nixpkgs.nixlore.dev>
References: <73401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73401#issuecomment-554247722
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that PPX dependencies are tricky.

Consider for instance the `eliom` package: it propagates `lwt_ppx` but does not propagate `ppx_tools_versioned`. The `ocsigen-toolkit` package, that has `eliom` as input, needs the `lwt_ppx` library but does not use the `ppx_tools_versioned` library.

The `ocsigen-toolkit` examples shows that it is not *necessary* that `lwt_ppx` propagate `ppx_tools_versioned` (since you may use the first without the last).

However, it may be convenient and less surprising for the end user to do the propagation.

I have no strong opinion on this particular case.
