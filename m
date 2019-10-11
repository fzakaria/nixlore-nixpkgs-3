From: "jahkeup" <jahkeup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simp_le: 0.9.0 -> 0.14.0
Date: Fri, 11 Oct 2019 04:10:04 +0000
Message-ID: <62283.c540893794@nixpkgs.nixlore.dev>
In-Reply-To: <62283@nixpkgs.nixlore.dev>
References: <62283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62283#issuecomment-540893794
X-GitHub-Login: jahkeup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add to the sense of urgency @JakeStanger noted (for bumping to `0.15.0`) the ACMEv1 API is due to be shuttered at the end of the month (October 31, 2019) per their brownout schedule: https://community.letsencrypt.org/t/end-of-life-plan-for-acmev1/88430/3

I bumped the dependency (both `certbot`/`acme` & `simp_le-client`) myself in an overlay in attempt to seamlessly support the move to the v2 API, but it seems the `security.acme` module implementation may need some changes to make the move possible - I *think* there's additional flags needed though I'm not familiar enough with the specific tool to say for certain.
