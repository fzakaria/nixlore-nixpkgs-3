From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos containers: use scopedImport
Date: Tue, 06 Oct 2015 22:10:07 +0000
Message-ID: <10258.c146016933@nixpkgs.nixlore.dev>
In-Reply-To: <10258@nixpkgs.nixlore.dev>
References: <10258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10258#issuecomment-146016933
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar @nbp, thanks for thinking about my problem.

@nbp You're right, I want to specify a particular version of nixpkgs for a container. But it's part of a more far-reaching plan :)

I saw the modules of @shlevy, and I have the same use case in that I want to specify a particular nixpkgs revision within the NixOS configuration. First, like @shlevy did, for the host machine, and then step by step I want to decouple the content of a nspawn/lxc/docker container or of a kvm/xen virtual machine from the nixpkgs revision of the host machine.

What I could imagine is to extend the `nixPath` option by a `nixRev` option which is valid only if `nixPath` points to a git repository. If `nixRev` would then be set to `HEAD` by default, then the extended `nixPath` would mimic the current behavior but it would also allow to easily make the configuration deterministic in a self-contained way.

But first I have to understand how to use the `nixPath` and `scopedImport` options properly :)
