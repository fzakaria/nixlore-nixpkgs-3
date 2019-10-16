From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.onnx: init at version 1.6.0
Date: Wed, 16 Oct 2019 19:41:51 +0000
Message-ID: <71211.c542860341@nixpkgs.nixlore.dev>
In-Reply-To: <71211@nixpkgs.nixlore.dev>
References: <71211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71211#issuecomment-542860341
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pip installed version likely dumps it into the same directory as all the other packages, so it gets to fuse all directory paths into one coherent path. Nixpkgs doesn't get this benefit since it's a series of storepaths.

Seeing as python2 is EOL in 1.5 months, I'm fine with just saying `disabled = isPy27` and moving on. @FRidh thoughts?
