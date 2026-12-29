From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.Rhdf5lib: avoid vendored libraries
Date: Tue, 29 Dec 2026 22:16:23 +0000
Message-ID: <609123.r6552181092@nixpkgs.nixlore.dev>
In-Reply-To: <609123@nixpkgs.nixlore.dev>
References: <609123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609123#pullrequestreview-6552181092
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229221623.s-qWPEzFlI85ZqCI2dnQ3njgfIHwCM0iOmXKzh_wpfc@z>

Approved.

After a fun brainstorm on Matrix

- This is a good solution, all the dependent packages are fixed, and the hdf5 from nixpkgs is propagated to them. It is also used to compile Rhdf5lib.
- The apiVersion is fixed to 1.14. This may break in the future when Rhdf5lib changes the version requirement. We could set apiVersion from a source file, but that would be IFD, and that's a bad idea.
- The tests are currently not run, but if they were, they would fail. A test is checking the hdf5 library version instead of the API version.

Good to go.

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
