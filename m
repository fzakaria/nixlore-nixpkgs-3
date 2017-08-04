From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-Compilation: State of the union for x86_64-linux binaries on darwin
Date: Fri, 04 Aug 2017 23:25:09 +0000
Message-ID: <27934.c320373714@nixpkgs.nixlore.dev>
In-Reply-To: <27934@nixpkgs.nixlore.dev>
References: <27934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27934#issuecomment-320373714
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I am trying to solve the `dockerTools` problem for my team. So far I have got [HyperKit](https://github.com/moby/hyperkit) working within Nix and have a script to configure it as a remote builder. You can find my work here:

https://github.com/puffnfresh/nixpkgs/tree/feature/hyperkit-builder

I would like to try a few different things:

1. Write a better wrapper around starting the remote builder container, at the moment you have to know/care about disk size and DHCP
2. VPNKit might be useful
3. I'd like to get /nix/store via a 9P mount (I have a version of Diod which can do 9P on Darwin) then combine that with OverlayFS

Then I'd like to think about turning the remote builder into a:

1. Build substituter
2. Backend for `runInLinuxVM`

I'm confident that HyperKit is the appropriate tool for producing x86_64-linux on x86_64-darwin.
