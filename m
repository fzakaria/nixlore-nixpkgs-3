From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomobile: init at 20190319-167ebed
Date: Mon, 08 Apr 2019 22:03:50 +0000
Message-ID: <59018.c481025429@nixpkgs.nixlore.dev>
In-Reply-To: <59018@nixpkgs.nixlore.dev>
References: <59018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59018#issuecomment-481025429
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the instructions to run the meta checks locally:

 * https://github.com/NixOS/ofborg/#running-meta-checks-locally

With preliminary testing it looks like it doesn't eval for darwin; it will eval with only linux as a platform, and will not eval with only darwin as a platform. This points towards it not evaluating on darwin.

Preliminary look, `cannot coerce a function to a string` is the kind of error you'll see when trying to use something that's not derivation like a derivation would be used. I'm thinking that `xcodeenv.composeXcodeWrapper` is being misused as `xcodeWrapper`; but I do not know how as I know next to nothing to how Nixpkgs works on Darwin.
