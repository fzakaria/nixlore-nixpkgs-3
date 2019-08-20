From: "christian-marie" <christian-marie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does runInLinuxVM really need "kvm" in systemFeatures?
Date: Tue, 20 Aug 2019 15:25:18 +0000
Message-ID: <67079.c523066078@nixpkgs.nixlore.dev>
In-Reply-To: <67079@nixpkgs.nixlore.dev>
References: <67079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67079#issuecomment-523066078
X-GitHub-Login: christian-marie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the helpful suggestion.

I tried this, and could indeed remove kvm as a requiredSystemFeature from the top-level derivation returned from dockerTools.buildImage.

Unfortunately that derivation still depends on a separate layer as the call to runInLinuxVM is nested [1]. I don't know of a way to override any "deeper".

Would it make sense to make the usage of kvm optional and configurable? I could produce a patch given some guidance on the user interface.

[1] https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/default.nix#L164
