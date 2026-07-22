From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide options for storing secrets outside the Nix store
Date: Wed, 22 Jul 2026 10:50:42 +0000
Message-ID: <24288.c5044908223@nixpkgs.nixlore.dev>
In-Reply-To: <24288@nixpkgs.nixlore.dev>
References: <24288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-5044908223
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar as maintainer of Grafana I checked the box for the grafana module.

You hinted at the rationale already, it has a builtin mechanism to read from a file (or env-variable).

My understandingf was that we need to provide easy-to-use primitives in modules to allow people to read secrets from files outside the store, not to prevent in-store secrets all-together (which isn't really realistic since every other VM-test rightfully does `my-super-secret = pkgs.writeText "foo" "bar"`).

IMHO Grafana is actually the best-case: it's written in accordance to RFC 42 and upstream provided a way to inject secrets (whether that's `$__file` or a `*File`-setting, I don't care too much) on its own.

I kinda view this as todo-list that people should check once they addressed something. I believe that Grafana is a false-positive (and this comment should document sufficiently why that's the case) and thus can be checked already. Hope that's OK :)
