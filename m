From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: isArm -> isAarch32
Date: Tue, 20 Mar 2018 13:35:17 +0000
Message-ID: <37401.c374599398@nixpkgs.nixlore.dev>
In-Reply-To: <37401@nixpkgs.nixlore.dev>
References: <37401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37401#issuecomment-374599398
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Should `isArm` be true or false on `aarch64`? If it's `true`, then people will accidentally write conditionals that match both when they really just want 32-bit Arm. If it's `false`, then (empirically!) people will be confused, because everyone (reasonably) thinks of aarch64 as "being Arm" in some meaningful sense.

Would you object to `is32BitArm`?
