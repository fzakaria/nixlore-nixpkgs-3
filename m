From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Wed, 21 Aug 2019 08:22:03 +0000
Message-ID: <66496.c523351894@nixpkgs.nixlore.dev>
In-Reply-To: <66496@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#issuecomment-523351894
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am working on refactoring of nixos kubernetes module, that will also take into account this package.

@offlinehacker Sounds good! 

To be honest, my thoughts on the Kubernetes module of the future are... a bit more radical, perhaps. :-) I'm working on a proposal along the lines of:

- Pull the existing module out of NixOS/nixpkgs and into a separate dedicated repository.
- A new minimal module will be available in nixpkgs allowing for simple enable/disable and custom config of main kubernetes components (apiserver, controller-manager, scheduler, kubelet)
- The smart kubernetes module we have today will be available as an out-of-tree module much like Simple NixOS Mailserver - perhaps as a flake.
- The future in-tree Kubernetes module will be "Kubernetes the hard way". No magic, No auto-provisioning of secrets or dynamic config.

Besides reducing the number of kubernetes NixOS options from ~145 to ~20, it will also become much easier to support many different versions of Kubernetes with the same module. In fact, I looked into 1.15 a bit further yesterday, and it looks like there's at least one option that has to be removed on the kubelet, since the `--allow-privileged` flag has been removed. If we get rid of all these very specialized options, module maintenance and backward compatibility becomes less of a pain.

Anyway.. This will definitely not happen for 19.09. So let's discuss that later.

> Before that happens, if you can help fixing current tests, when you get back, it would be much appreciated

Sure thing.
