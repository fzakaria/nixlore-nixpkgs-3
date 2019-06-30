From: "dkg" <dkg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: change default keyserver to non-SKS
Date: Sun, 30 Jun 2019 16:16:10 +0000
Message-ID: <63952.c507048690@nixpkgs.nixlore.dev>
In-Reply-To: <63952@nixpkgs.nixlore.dev>
References: <63952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63952#issuecomment-507048690
X-GitHub-Login: dkg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi!  as one of the folks whose OpenPGP certificate has been affected by this flooding attack, as the author of [draft-dkg-openpgp-abuse-resistant-keystore](https://tools.ietf.org/html/draft-dkg-openpgp-abuse-resistant-keystore) which describes the attack, and as one of the debian developers responsible for co-maintaining both GnuPG and SKS, i'm definitely interested in this sort of change.

I'm not convinced that the nice simple change you've done is correct, though. :/  What sort of tests have you run?

In particular, i'm concerned that `http_session_new()` in `dirmngr/http.c` adjusts what certificate authority to use based on whether the selected keyserver is the default keyserver or not.  if it is the default, it switches acceptable certificate authorities over to Kristian Fiskerstrand's custom authority, which is dedicated to providing certificates for the SKS pool.  That authority, of course, has *not* signed off on the X.509 cert offered by keys.openpgp.org.  So if it is willing to accept certifications from Kristian's CA to a server that is *not* the SKS pool, that seems like a problem.  I've [reported it upstream](https://dev.gnupg.org/T4593).

I note that later in the same function, the system CAs might be added as well, which might be why this appears to work for you.  i note that `add_system_cas` will not be explicitly set to 1 when `is_hkps_pool` is set.  But perhaps it is initialized as 1 because the caller is setting `HTTP_FLAG_TRUST_SYS` unilaterally?  that would mean that dirmngr was being overly permissive in accepting system CAs for the HKPS SKS pool itself, when we know they should only be validated by Kristian's CA.  I've [reported that upstream as well](https://dev.gnupg.org/T4594).
