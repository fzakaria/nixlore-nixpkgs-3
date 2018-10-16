From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix regex for separating lib and bin
Date: Tue, 16 Oct 2018 06:54:29 +0000
Message-ID: <48020.c430122189@nixpkgs.nixlore.dev>
In-Reply-To: <48020@nixpkgs.nixlore.dev>
References: <48020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48020#issuecomment-430122189
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this fix alone isn't enough. It causes a mass rebuild. We need to wait for the mass rebuild to finish and see if all dependent packages still build. We typically bundle several mass rebuilding changes on `staging-18.09` and merge them into release-18.09 when the rebuilds are done and everything looks ok. This may take some time because `staging-18.09` has low build priority, and the results need to be reviewed first.
