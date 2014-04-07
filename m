From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make glibc compilation more pure.
Date: Mon, 07 Apr 2014 05:24:59 +0000
Message-ID: <2131.c39697056@nixpkgs.nixlore.dev>
In-Reply-To: <2131@nixpkgs.nixlore.dev>
References: <2131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2131#issuecomment-39697056
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If by "bootstrapping ar" you mean the binary bootstrap tarball, then I think the bootstrap binutils, gcc etc should not be under NixOS control.  The bootstrap process should work and should produce identical results when the bootstrap tarball is from NixOS or if it consists of FSF/Ubuntu/Debian/whoever binaries.

That's important to create a trusted build.  Thus we shouldn't depend on a lot of new features from the bootstrap binaries. I'd like to fix this issue without depending on new bootstrap binaries.
