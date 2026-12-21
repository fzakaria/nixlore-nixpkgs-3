From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Mon, 21 Dec 2026 05:44:20 +0000
Message-ID: <598263.r6434760774@nixpkgs.nixlore.dev>
In-Reply-To: <598263@nixpkgs.nixlore.dev>
References: <598263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598263#pullrequestreview-6434760774
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221054420.28NOEgFYMUA8aJG5GxrcXQXrQ6n5gxI3ZgG1CxQdD7M@z>

Changes requested.

I note that there is [another PR](https://github.com/NixOS/nixpkgs/pull/585745) that is simultaneously trying to update this package; it would be ideal to decide which PR is going to be progressed. The other PR also includes the `token2-piv-tool` CLI, which would be good to have included in the final package.

It might be worth adding a thin module for this package, such as `programs.fido2-manage`, that enables `services.pcscd`, else this warning will pop-up with the wrong instructions for NixOS users.
https://github.com/user-attachments/assets/e52d8e71-2fab-4294-9092-23e4610867f7

I have built this on `x86_64-linux` and tested it with a Solo 2 Security Key with FIDO2/Passkeys using `token2-key-manager` and `fido2-manage`. It works okay, but after changing my pin I could no longer see my passkeys in the GUI, although they remain present. I am assuming this is a bug as `Token2` [states](https://www.token2.com/pages/fido2-token-management-tool-fido2-manage-exe) that it should work with any brand.
> Any brand: the tool works with FIDO2.1 keys from any manufacturer, not only Token2.
