From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Sun, 06 Dec 2020 02:58:05 +0000
Message-ID: <75079.c739447028@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-739447028
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The question remains: what would you expect such a declaration to do? How would the system behave differently in the presence of this declaration?

It shouldn’t stop PyTorch from building, because you might be building it on a different system than you’ll run it on. It shouldn’t stop PyTorch from installing, because the system configuration might change after installing it (insofar as “installing” is even a thing in Nix). It shouldn’t stop PyTorch from loading, because other PyTorch backends still work even if the CUDA backend isn’t available. It shouldn’t attempt to automatically load the Nvidia driver, for a number of obvious reasons (e.g. that’s a dangerous thing to allow a non-root user to do, it doesn’t know which version to use, the system might not even have an Nvidia card, or it might be using the incompatible Nouveau driver).

I think the best you can hope is that `torch.cuda.init()` raises a runtime error—which is exactly what happens now. Perhaps you might propose patching the error message with NixOS-specific advice? But I don’t think there’s any package-level declaration, even hypothetical, that would actually help anyone here.

I still think the real problem is simply the confusing names and semantics of the relevant NixOS options, and if there was one option for “enable Nvidia” or “enable CUDA” that didn’t talk about extraneous things like X and OpenGL, users wouldn’t have trouble finding it.
