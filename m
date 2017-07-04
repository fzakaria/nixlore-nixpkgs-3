From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic init at 1.6.1
Date: Tue, 04 Jul 2017 07:08:40 +0000
Message-ID: <26584.c312798244@nixpkgs.nixlore.dev>
In-Reply-To: <26584@nixpkgs.nixlore.dev>
References: <26584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26584#issuecomment-312798244
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it normal to patch all script interpreters in a postPatch?

The script interpreters are patched in the `fixupPhase`. Sometimes, though, it is necessary to have them patched already during the build. In that case you could patch them yourself manually or by calling `patchShebangs`.
