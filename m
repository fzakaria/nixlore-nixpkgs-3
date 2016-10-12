From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Glibc with shell
Date: Wed, 12 Oct 2016 16:11:29 +0000
Message-ID: <4998.c253259918@nixpkgs.nixlore.dev>
In-Reply-To: <4998@nixpkgs.nixlore.dev>
References: <4998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4998#issuecomment-253259918
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c Yes, I've seen that it can be done this way but IMO this is worse because now any user who runs `nix-collect-garbage` can potentially break builds.

It can be workarounded by a pinned `bash` but system administrator needs to update it manually and add it and all its dependencies to `build-sandbox-paths`. Of course this can be automated but this seems clunky anyway and I believe that getting rid of an impurity altogether is better.

EDIT: reworded because it looked like a mess ~_~
