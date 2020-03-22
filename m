From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildSkawarePackage: pass through extra args
Date: Sun, 22 Mar 2020 20:55:13 +0000
Message-ID: <75322.c602271622@nixpkgs.nixlore.dev>
In-Reply-To: <75322@nixpkgs.nixlore.dev>
References: <75322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75322#issuecomment-602271622
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I’m gonna revert this, because if you are debugging you can just add the extra argument to `buildSkawarePackage` proper or use `overrideDerivation` to add it after the fact. 

e.g. `outputs` wasn’t added and `meta` has strange semantics now.
