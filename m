From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Fri, 25 Sep 2020 13:59:11 +0000
Message-ID: <87661.c698945283@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-698945283
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am very much a fan of sandboxing, but IMHO sandboxing needs to happen on a granular, and per-service level. Also see the discussion around https://github.com/NixOS/nixpkgs/pull/93305#issuecomment-660075820.

I don't think we should have a generic sandboxing module that hides/groups specific sandboxing properties behind a number, and potentially breaks services in the feature.
I don't think we can change the default of that option in any effective manner, or reason about what will change / might break when doing so.

"Not breaking existing services by being very explicit with what to sandbox" is also the route systemd went with each sandboxing option, for similar reasons.


IMHO, we should keep sandboxing and isolating more services, writing release notes on our way (so people know how to migrate / adapt), but I don't think a generic sandboxing module is the right approach.
