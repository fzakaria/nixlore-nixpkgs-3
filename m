From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Thu, 27 Feb 2020 06:55:06 +0000
Message-ID: <70910.c591813237@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-591813237
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are current PRs that will depend on having a packaged TF 1 variant due to the sunsetting of contrib, see #61253

Which currently does not work, because neither `tensorflow` and `tensorflow-bin` currently work. The former because it relies on Bazel 1 (#77771), so this requires keeping a Bazel 1 derivation around. Also, Tensorflow 1.15 require patches to work with the current glibc (#81035, but you'd know ;)).

These things are only going to get worse as the ecosystem moves on and Google loses interest to maintain the 1.15 branch.

I think at this point, it makes most sense to switch to Tensorflow 2, since that is what most people will expect now and is required by various high-profile projects (e.g. Hugging Face transformers). Tensorflow 1.15 and projects that rely on it could always be packaged in NUR.

Random observation: a lot of these packages are quite high-friction. I have started packaging my own PyTorch because the nixpkgs version is usually trailing quite a bit. Also, the libtorch C++ API breaks between releases, so we always have to cherry pick releases that line up with the `tch-rs` binding anyway.

I wonder if these packages belong in nixpkgs, rather than a specialized NUR repository. PyTorch and Tensorflow, probably, because people expect to be able to fire up a Jupyter notebook and experiment. But if they are always going to be held back because they are moving fast and updating them breaks other derivations in nixpkgs, we'd always be shipping ancient Tensorflow and PyTorch versions.
