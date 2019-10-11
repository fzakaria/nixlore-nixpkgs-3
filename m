From: "courajs" <courajs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx's enableACME fails because of ACMEv1 EOL
Date: Fri, 11 Oct 2019 14:51:51 +0000
Message-ID: <70966.c541097158@nixpkgs.nixlore.dev>
In-Reply-To: <70966@nixpkgs.nixlore.dev>
References: <70966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70966#issuecomment-541097158
X-GitHub-Login: courajs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More information here: https://community.letsencrypt.org/t/end-of-life-plan-for-acmev1/88430/3

This actually happened as part of a warning "brownout period"- they'll be disabling v1 account creation in November, and this is a tactic to get people to notice and upgrade. I was hit by this yesterday too. The brownout period should be over later today; you can check status here: https://letsencrypt.status.io

Preferably this upgrade should happen by the 16th (five days from now), and it should really happen before November, as the feature will stop working for all new users and will be really confusing.

New deployments will not be able to create the acme account or register domains after October 31, or during the October brownout period of 16th -18th.

Anyone with a deployment will be able to provision certificates for new domains until June of 2020 on that same server (using the same ACME "account").

Deployments + domains that have already provisioned a cert should be able to renew until June of 2021
