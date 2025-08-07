From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable debug symbols for all packages
Date: Thu, 07 Aug 2025 13:47:49 +0000
Message-ID: <18530.c3164278652@nixpkgs.nixlore.dev>
In-Reply-To: <18530@nixpkgs.nixlore.dev>
References: <18530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18530#issuecomment-3164278652
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that `separateDebugInfo` and `nixseperatedebuginfod` now exist, the storage space consideration only really applies to Hydra. It would be _really_ helpful if this could be implemented, it's otherwise rather cumbersome when trying to debug an intermittent / non-reproducible fault (I've got no less than 4 null pointer dereferences I'm currently trying to get stack traces for) to have to add _another_ overlay just to enable debug symbols for the dependency tree of whatever app I'm using, wait for the fault to occur, and hope I notice the crash before the core dump gets garbage collected.
