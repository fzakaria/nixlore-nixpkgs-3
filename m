From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.37.5 -> 1.38.0
Date: Mon, 21 Dec 2026 02:50:26 +0000
Message-ID: <605225.c7899976546@nixpkgs.nixlore.dev>
In-Reply-To: <605225@nixpkgs.nixlore.dev>
References: <605225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605225#issuecomment-7899976546
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder whether we should try to patch the code to accept openssl instead of aws-lc.

if you're sticking with rustls, it's absolutely better to use aws-lc as its crypto backend; the upstream is much more responsible with more investment into techniques like formal verification, and upstream rustls prefers aws-lc. and you're using the nixpkgs version, so we can centrally update if there's a security issue.

that comment there is more about whether you'd like vendored rustls + system aws-lc vs. fully system openssl. personally, i strongly advocate for the former, because both of them have a much stronger track record than openssl. the main issue with a vendored (= pinned in Cargo.lock) rustls is that we can't centrally update it in nixpkgs and have it propagate immediately, whereas we can with openssl. in general, i prefer to eat the cost of vendoring in exchange for the track record of fewer security issues. but regardless of that general discussion, imo this is especially true for vaultwarden: they have a responsible upstream which cuts releases often, so i don't think we're losing much by using a vendored rustls, personally.
