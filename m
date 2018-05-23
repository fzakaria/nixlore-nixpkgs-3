From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.9.1 -> 1.10
Date: Wed, 23 May 2018 13:32:39 +0000
Message-ID: <38445.c391347810@nixpkgs.nixlore.dev>
In-Reply-To: <38445@nixpkgs.nixlore.dev>
References: <38445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38445#issuecomment-391347810
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steveeJ and others. Have a look at my branch here: https://github.com/johanot/nixpkgs/tree/kube-1.10 .. I did the following:

1. rebase with master
2. updated to kubernetes v1.10.3
3. updated dockerTools.pullImage statements to pull by digest as @srhb pointed out
4. updated kube-dns and kube-dashboard revisions
5. fixed (what seemed to be) the actual problem with the test cases. Various kube components were running out of memory while the tests were running. https://github.com/johanot/nixpkgs/commit/7a83df08365350838a291b6f91a481073ad6f942

Can you verify that the test cases run clean for you after pulling my changes? If so, we can start squashing/cherry-picking. :)
