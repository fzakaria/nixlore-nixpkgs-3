From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python.pkgs.google_cloud_storage: propagate setuptools
Date: Tue, 15 Oct 2019 22:07:30 +0000
Message-ID: <70900.c542425648@nixpkgs.nixlore.dev>
In-Reply-To: <70900@nixpkgs.nixlore.dev>
References: <70900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70900#issuecomment-542425648
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hrm, it's not really inspectable.

@FRidh I wonder if we could add some script in fixup phase warning/failing on non-progated setuptools, but code like `pkg_resources.declare_namespace(__name__)` present.

But out of the scope for this PR.

I looked at the python google package dependencies of `google_cloud_storage` (only those, not all, as it's a lot), and added setuptools manually where used (it was needed everywhere).
