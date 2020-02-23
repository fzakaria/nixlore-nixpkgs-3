From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ETags are wrong when serving files from the Nix store with nginx
Date: Sun, 23 Feb 2020 11:04:47 +0000
Message-ID: <80851.c590056682@nixpkgs.nixlore.dev>
In-Reply-To: <80851@nixpkgs.nixlore.dev>
References: <80851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80851#issuecomment-590056682
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ETags are compared per-resource, at least as far as I understand [RFC 7232](https://tools.ietf.org/html/rfc7232), which speaks in terms of target resources:

> Conditional request preconditions are based on the state of the
   target resource as a whole (its current value set) or the state as
   observed in a previously obtained representation (one value in that
   set). [...]

In which case, if true, it shouldn't matter if all resources share the same ETag. By the way, `iqhlq2b7rmki16cgyf1ll2wiimb6fk6x` is the corresponding Nix store hash. Do you run into any issues with the current behavior?
