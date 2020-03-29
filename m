From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: improve usability
Date: Sun, 29 Mar 2020 11:00:51 +0000
Message-ID: <65213.c605618685@nixpkgs.nixlore.dev>
In-Reply-To: <65213@nixpkgs.nixlore.dev>
References: <65213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65213#issuecomment-605618685
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh for any package that has transitive dependencies outside of the stuff that is always present (libc, libgcc...), `buildInputs ` have to be propagated in order for linking to succeed. I admit the fix implemented here is not perfect, but I haven't been able to come up with a better solution yet.

We could think about automatically splitting the `outputs`, but I'm not sure how to deal with packages that have an explicit `lib` in that case.
