From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio-demo: init at 0.14.23
Date: Fri, 28 Apr 2017 04:15:27 +0000
Message-ID: <25265.c297903043@nixpkgs.nixlore.dev>
In-Reply-To: <25265@nixpkgs.nixlore.dev>
References: <25265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25265#issuecomment-297903043
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, the demo tarball downloaded is gzip compressed, so renaming it to .xz causes the unpack phase to fail. You'll need to provide a modified `name` attr to the fetch instead of inheriting the common one.

Also maybe fix the inconsistent spacing around the `fetchurl`/`authenticatedFetch`/`abort` (right-justify the verbs) and maybe rename `versions` to `releases`.
