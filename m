From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Thu, 24 Jan 2019 02:39:18 +0000
Message-ID: <44047.c457045060@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#issuecomment-457045060
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer to use wrappers, as in #54525. There is a precedent for doing so (`wrapGAppsHook`). A wrapper is easier to debug and maintain than a patchset; I would get rid of the `PATH`-based plugin patch we already have if I knew how. A wrapper also gives more control to maintainers concerning how their application runs.
