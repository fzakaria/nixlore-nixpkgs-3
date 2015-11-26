From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Add option for building and/or deploying on a remote host
Date: Thu, 26 Nov 2015 14:39:48 +0000
Message-ID: <11279.c159929523@nixpkgs.nixlore.dev>
In-Reply-To: <11279@nixpkgs.nixlore.dev>
References: <11279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11279#issuecomment-159929523
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy Yeah, the remote build hook always copies back to the local machine which is pointless if the target is remote. Also, if everything already is built remotely, but not locally, nix will start building everything locally or possibly on another remote that doesn't have them, while in the end nothing will be copied to the target (this can be somewhat mitigated by having the remote machine as an ssh-binary-cache, though).
