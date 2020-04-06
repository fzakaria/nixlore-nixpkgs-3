From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.17.3 -> 1.18.0
Date: Mon, 06 Apr 2020 18:15:04 +0000
Message-ID: <83984.c609955267@nixpkgs.nixlore.dev>
In-Reply-To: <83984@nixpkgs.nixlore.dev>
References: <83984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83984#issuecomment-609955267
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM too. However, one should really take note of this changelog entry in particular when upgrading:

> kube-apiserver no longer serves the following deprecated APIs: (#85903, @liggitt) 
* All resources under apps/v1beta1 and apps/v1beta2 - use apps/v1 instead 
* daemonsets, deployments, replicasets resources under extensions/v1beta1 - use apps/v1 instead 
* networkpolicies resources under extensions/v1beta1 - use networking.k8s.io/v1 instead 
* podsecuritypolicies resources under extensions/v1beta1 - use policy/v1beta1 instead

---

I don't have any feeling of whether it's too late to for this to make it into 20.03. I'll let others decide of that. :) But merge to master, definitely.
