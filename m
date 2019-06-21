From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling plymouth hides ZFS password prompt
Date: Fri, 21 Jun 2019 12:36:30 +0000
Message-ID: <44965.c504409991@nixpkgs.nixlore.dev>
In-Reply-To: <44965@nixpkgs.nixlore.dev>
References: <44965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44965#issuecomment-504409991
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this when I enabled encryption yesterday. I discussed potential solutions with @samueldr on IRC. The most elegant imo would be to restructure the initrd script into something similar to `activationScripts`, where you can set dependencies between phases, preferably using @rycee's [DAG](https://github.com/rycee/home-manager/blob/master/modules/lib/dag.nix) library.
