From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] unzip: CVE-2019-13232 (release-19.03)
Date: Sat, 20 Jul 2019 09:57:02 +0000
Message-ID: <64910.c513454111@nixpkgs.nixlore.dev>
In-Reply-To: <64910@nixpkgs.nixlore.dev>
References: <64910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64910#issuecomment-513454111
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wouldn't hurry with backporting this, as I see it causes multiple regressions.

I agree, setting up as [WIP] until we fix the regression. At the moment I know of only one, ``haskell.zip-archiver`` is using a zip archive in their tests that this patch detects as a zip bomb, reported upstream and being discussed if we disable tests for this package until this is fixed upstream.
