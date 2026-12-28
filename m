From: "thegleich" <thegleich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: MetadataCheck related build failures
Date: Mon, 28 Dec 2026 01:47:32 +0000
Message-ID: <608011.c8135925387@nixpkgs.nixlore.dev>
In-Reply-To: <608011@nixpkgs.nixlore.dev>
References: <608011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608011#issuecomment-8135925387
X-GitHub-Login: thegleich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vimiv-qt` is affected as well and isn't on the list yet:

    Executing pythonMetadataCheckPhase
    No package metadata was found for vimiv-qt

Its `setup.py` has `name="vimiv"`. Overriding `pname = "vimiv"` fixes the build for me (0.9.0, aarch64-linux).

cc @dschrempf
