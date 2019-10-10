From: "JakeStanger" <JakeStanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simp_le: 0.9.0 -> 0.14.0
Date: Thu, 10 Oct 2019 21:28:02 +0000
Message-ID: <62283.c540806974@nixpkgs.nixlore.dev>
In-Reply-To: <62283@nixpkgs.nixlore.dev>
References: <62283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62283#issuecomment-540806974
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of `simp_le` is now returning 403 errors from LetsEncrypt with `security.acme.certs` and `enableACME` (nginx), so updating this is a matter of urgency.

```json
{
  "type": "urn:acme:error:unauthorized",
  "detail": "Account creation on ACMEv1 is disabled. Please upgrade your ACME client to a version that supports ACMEv2 / RFC 8555. See https://community.letsencrypt.org/t/end-of-life-plan-for-acmev1/88430 for details.",
  "status": 403
}
```

To add to this, the package needs to be updated to `0.15.0` for ACMEv2 support, not `0.14.0` as this PR targets.
