From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #7272 - re-Add modulesPath and add error context on module arguments evaluation.
Date: Wed, 27 May 2015 16:49:41 +0000
Message-ID: <7835.c105990530@nixpkgs.nixlore.dev>
In-Reply-To: <7835@nixpkgs.nixlore.dev>
References: <7835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7835#issuecomment-105990530
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, since `modulesPath` got removed, a lot of people seems to have uploaded a new version of their own clone of the `amazon-image.nix` file, which unfortunately relies on `modulesPath`, and there is no simple way to remove it.

Yes, `importArgs` is ugly, but for the moment Nix language does not give us a _proper_ way to investigate if one argument is necessary or for the evaluation of imports.  (while writing that, I think there might be an ugly way of doing it)

In the mean time, I prefer to add `modulesPath` back, and add `importArgs` attribute, as a work-around until we got a proper module-import logic.
