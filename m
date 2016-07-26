From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs search hanging the system
Date: Tue, 26 Jul 2016 20:04:19 +0000
Message-ID: <6515.c235387726@nixpkgs.nixlore.dev>
In-Reply-To: <6515@nixpkgs.nixlore.dev>
References: <6515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6515#issuecomment-235387726
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it sounds to me like the database is blown up or something; on the other hand I haven’t used `nix-env` in quite a while; it has never performed very well, since it needs to evaluate everything in nixpkgs to list anything.
e.g. installation should be done with the attribute name (`-iA`) instead of the derivation name, then it is instantaneous.
