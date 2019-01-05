From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: Enable the --ignore-case patch
Date: Sat, 05 Jan 2019 14:15:48 +0000
Message-ID: <52630.c451659241@nixpkgs.nixlore.dev>
In-Reply-To: <52630@nixpkgs.nixlore.dev>
References: <52630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52630#issuecomment-451659241
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick explanation: all PRs that trigger a high number of rebuilds should go to the `staging` branch so we can bundle multiple mass-rebuilding changes. Rebuilding a large number of packages on `master` for a single PR would be inefficient and delay development of other changes.

From `staging`, a bundle of changes will be merged to `staging-next` and eventually to `master` when it  has stabilized on our CI. The details are explained in the workflow document linked above.
