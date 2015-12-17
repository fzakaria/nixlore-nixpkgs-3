From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Add option for building and/or deploying on a remote host
Date: Thu, 17 Dec 2015 13:09:03 +0000
Message-ID: <11279.c165448133@nixpkgs.nixlore.dev>
In-Reply-To: <11279@nixpkgs.nixlore.dev>
References: <11279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11279#issuecomment-165448133
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I agree there is some duplication between this, the remote build hook and NixOps. But...

The build hook supports remote builds but forces everything to be copied back to the local machine.

NixOps doesn't support remote builds except through the build hook (or does it?). Also, NixOps comes with other stuff: the network definition and the stateful deployment model. There are situations where that is not needed or not acceptable. NixOps is a nice tool that has a particular way of handling NixOS deployments, but I don't think that has to be the only way to deploy NixOS on remote hosts.

`nixos-rebuild` handles NixOS builds and activation. The ssh functionality extends that to remote hosts. I don't see that as a terrible feature creep.

I think that, ideally, the ordinary `nix-build` tools should support remote-only builds. `nixos-rebuild` could then be a bit simpler (but would still need the concepts of target and build hosts).

We could also have a separate `nixos-rebuild-remote` tool. That is OK with me, but it would probably not be able to use `nixos-rebuild`, but rather re-implement it (like I've done in this PR). This means we have two places to maintain the NixOS activation process in.

To summarize: If people don't regard this tool as useful (because of the existence of NixOps or whatever), then I can move it outside nixpkgs. If people find it useful but don't want to bloat `nixos-rebuild`, I can move it to a separate (`nixos-rebuild-remote`?) tool. My opinion is that it is useful (I use it, and have used variants of it for a long time), and that the combination of `nixos-rebuild` + `nixos-rebuild-remote` would be less maintainable than this implementation of `nixos-rebuild`.
