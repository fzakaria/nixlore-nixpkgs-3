From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.gdal broken on x86_64-darwin
Date: Thu, 01 Sep 2016 17:36:44 +0000
Message-ID: <18194.c244153716@nixpkgs.nixlore.dev>
In-Reply-To: <18194@nixpkgs.nixlore.dev>
References: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194#issuecomment-244153716
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lancelotsix fixing gdal is indeed the right solution.

Even so, I was thinking we could maybe split Django into multiple outputs. However, that seems like a lot of work, and for what really. We could make a Django-small where we drop such dependencies, or, even easier and in my opinion just fine, and that is to drop django as a dependency of hypothesis. If someone wants to use hypothesis to test Django models, then they can just include Django themselves. We just need to put a note in the hypothesis expression then.
