From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.m2crypto: swig2 as nativeBuildInput so it can be invoked
Date: Fri, 08 Mar 2019 12:20:18 +0000
Message-ID: <57055.c470910190@nixpkgs.nixlore.dev>
In-Reply-To: <57055@nixpkgs.nixlore.dev>
References: <57055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57055#issuecomment-470910190
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only inputs in nativeBuildInputs end up on PATH, which has always been the idea but recently enforced for pythonPackages.  Build with and without this change you'll notice a one-line difference (ha!) where it won't run swig before but does with this fix.
