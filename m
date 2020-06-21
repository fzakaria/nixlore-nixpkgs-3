From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox VERR_VERSION_MISMATCH
Date: Sun, 21 Jun 2020 11:45:52 +0000
Message-ID: <62980.c647117120@nixpkgs.nixlore.dev>
In-Reply-To: <62980@nixpkgs.nixlore.dev>
References: <62980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62980#issuecomment-647117120
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been breaking VirtualBox deployments with NixOps for a while now, I've been working around it by setting
```
virtualisation.virtualbox.guest.enable = lib.mkForce false;
```
in the VM configuration. Once the VM has been deployed the line can be removed without causing the crash.
