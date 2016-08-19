From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos filesystems: unify special filesystems handling
Date: Fri, 19 Aug 2016 13:41:32 +0000
Message-ID: <17822.c241021263@nixpkgs.nixlore.dev>
In-Reply-To: <17822@nixpkgs.nixlore.dev>
References: <17822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17822#issuecomment-241021263
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to also rewrite hidepid module to set needed options here -- it would be much cleaner and preserve our mount options (which hidepid would now lose on remount). However, it would require making `boot.specialFileSystems` a set after all to be able to add an option, and thus #11484 (toposort).

cc @joachifm
