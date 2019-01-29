From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: use provided PAM login configuration wherever possible
Date: Tue, 29 Jan 2019 10:50:42 +0000
Message-ID: <21860.c458495582@nixpkgs.nixlore.dev>
In-Reply-To: <21860@nixpkgs.nixlore.dev>
References: <21860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21860#issuecomment-458495582
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, guys. After two years, there's finally interest in this.  
I don't even have a NixOS installation right now, even though I'm using Nix on many systems.  
Can't promise much, but if I get around to install a VM in the near future, I'm happy to pick this up a again, no promises.  
What I can tell you however is that PAM is not difficult to grasp, after reading its manuals, esp. `pam(8)` and `pam.d(5)`. In a nutshell, it works like this: Whenever a service authenticates against PAM, PAM looks up the matching service name in `/etc/pam.d/$NAME`, e.g. `ssh`, `login` or `gdm`. There are four "groups" in each such definition, *account*, *auth*(entication), *password* and *session*. These groups are made up of references to PAM "modules", i.e. plugins, with or without parameters, which are processed in the order defined, each within the respective group. For the authentication to succeed, all checks in *accounts* (which includes authorization aspects) have to pass, plus the checks in *auth*. *password* is only for updating passwords AFAIK and *session* for supplementary actions. Each module can implement functionalities in up to any four of those groups. Lastly, there are *control* keywords which define success and failure are being handled.
