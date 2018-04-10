From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Tue, 10 Apr 2018 01:26:28 +0000
Message-ID: <38624.r110654500@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#pullrequestreview-110654500
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've mentioned this in some other threads (I swear I created an issue for tracking it but I can't find it now), but I do think code signing needs to be a very carefully guarded option. I think of it like a fancier version of setuid and the pain we've had to deal with in the past around it. But unlike setuid, the mere presence of a valid signing key on a machine is basically circumventing Apple's entire "signed code" checking mechanism, because if an attacker gains control over that key (and local codesigning checks are trying to protect even against local attackers), they can sign arbitrary code.

Furthermore, even if we try to be exceptionally careful about it, the `security` interface to the keychain is pretty footgun-flavored. By that, I mean that Apple's keychain services authenticate/authorize access by the hash (as far as I've been able to tell) of the program making the request. So if you make a request from the CLI to get at a private key with `security`, the UI prompt will ask if the user wants to grant `security` that access. If the user says to always authorize it, subsequent requests for that key using `security` will succeed.

This means that the keychain API is really only safe to use from compiled code. Python has an interface to it, but it suffers from a similar issue, and you'll be granting access to `python` rather than the specific script.

Now, given that `codesign` is its own program I don't know how Apple deals with authorization to access it, but I do think we need to be quite careful and deliberate about how we use it.
