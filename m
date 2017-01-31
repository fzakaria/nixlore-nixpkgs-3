From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Add support for building Swift packages with deps
Date: Tue, 31 Jan 2017 18:10:32 +0000
Message-ID: <22138.c276443906@nixpkgs.nixlore.dev>
In-Reply-To: <22138@nixpkgs.nixlore.dev>
References: <22138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22138#issuecomment-276443906
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the version constraints from Package.swift are /not/ required to be exact, and while that's a useful feature that means this implementation of "fetchswift" is not deterministic :(.  It just appeared to work in my testing because none of the projects had upstream dependencies change.

Maybe generating and including a "Package.pins" would do the trick? Anyway just an FYI for anyone looking at this :).
