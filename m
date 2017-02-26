From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Sun, 26 Feb 2017 11:19:02 +0000
Message-ID: <22764.c282548960@nixpkgs.nixlore.dev>
In-Reply-To: <22764@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#issuecomment-282548960
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apart from that, there is at least a design question which needs to be answer, which is: should we consider the closure of the excluded modules or only a single module at a time?

To answer my-self.  We only want to exclude a single module instead of the closure of modules, because the list of imports of a module can refer to common modules.

Counting the number of time a module is imported would be a nightmare to understand, and be a terrible interface.

Having to list all modules imported by the disabled modules would be painful but would at least be easy to understand as opposed to any automatic system decision.
