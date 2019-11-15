From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwt_ppx: fix dependency propagation
Date: Fri, 15 Nov 2019 11:22:33 +0000
Message-ID: <73401.c554323152@nixpkgs.nixlore.dev>
In-Reply-To: <73401@nixpkgs.nixlore.dev>
References: <73401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73401#issuecomment-554323152
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zimmi48 No problem!
@vbgl I don't understand how that's possible.

Note that I was also using `lwt_ppx` but I wasn't using `ppx_tools_versioned` (as far as I know, since I don't even know what that is for), just like `ocsigen-toolkit`, so why did I get the error above but `ocsigen-toolkit` builds fine?

I see that `ocsigen-toolkit` doesn't use `dune`, is that the reason? I mean, do I get the error because `dune` needs `ppx_tools_versioned` when I add `lwt_ppx` to my `dune` file as a library dependency?

If you see the error above, you will see that the error happens because there is a `requires (...) ppx_tools_versioned` stanza which comes from a file called `dune-package` which belongs to the `lwt_ppx` derivation. So this must be the reason why `dune` fails if I don't propagate `ppx_tools_versioned` through the Nix dependency mechanism, as I'm not really using `ppx_tools_versioned`.

In other words, I'm guessing that `ocsigen-toolkit` builds fine with `lwt_ppx` but without `ppx_tools_versioned` simply because it doesn't use `dune`, but if anyone tries to add `lwt_ppx` as a dependency to a project that uses `dune` as a build tool, it will also fail with the error above once `lwt_ppx` is added to the `dune` and `.nix` files, assuming that `ppx_tools_versioned` is not being propagated or added to the `.nix` file, simply because `dune` picks up that stanza from `lwt_ppx`'s `dune-package` file.
