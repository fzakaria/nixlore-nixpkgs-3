From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Mon, 14 Dec 2026 09:36:56 +0000
Message-ID: <547171.c7694053236@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#issuecomment-7694053236
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214093656.oWWc2acTZKFtBbIQMM38Ukk7ze9e3Sp_vB2bllpqrXc@z>

> Vars takes care of how to generate secrets while the contract takes care of how a service can ask for a secret.

Hence my proposal to separate consumer concerns out of the vars (provider/generator). Today there is this `deploy` flag: https://github.com/NixOS/nixpkgs/pull/547171/changes#diff-4870f84bd934b1e77301dff37b236ac73093b5e4c28d29e776f1b2bda88ec735R38

This duplicates the information a consumer edge already has.  If a services consumes it, it must be deployed. 
If the deploy flag stays: what should happen if deploy = false but the service declares a consumer? Or the other way around, where should it be deployed if no services needs it?

In my zerotier example above, this leads to 2 problems:
- jon must declare the identities of sara and bob to compute their IPs (because there is no seperate provider / consumer idea yet)
- If someone forgets deploy = false, jon receives the private keys of both machines.

So I propose: Vars drops `deploy` (and potentially other consumer concerns) and fulfills only fileSecrets requests.
