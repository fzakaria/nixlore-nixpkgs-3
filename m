From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Tue, 20 Aug 2019 20:10:57 +0000
Message-ID: <66496.r277388049@nixpkgs.nixlore.dev>
In-Reply-To: <66496@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#pullrequestreview-277388049
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good work!.. However, the current RBAC and DNS-tests are broken for Kubernetes 1.15 at least? I think we better get these tests to pass before moving on. I'm vacationing on a very slow reserve laptop on a very slow connection, so I won't be able to help testing before Monday, sorry.

`mk-docker-opts.sh` probably needs to be vendored for the default Flannel setup to work (unless we change that), since the script is no longer present in the kubernetes src tree. That's what I can think of right now; there might be more work needed for the tests to pass with v1.15 though.

Also, can you bump revisions again for 1.13.X, 1.14.X and 1.15.X - due to CVE-2019-9512 and CVE-2019-9514. I thiiink we aren't affected in Nix, since we inject the newest go-version, but still.
