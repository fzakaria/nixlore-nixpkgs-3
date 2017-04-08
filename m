From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME with multiple certificates for a single domain
Date: Sat, 08 Apr 2017 16:08:36 +0000
Message-ID: <24731.c292727516@nixpkgs.nixlore.dev>
In-Reply-To: <24731@nixpkgs.nixlore.dev>
References: <24731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24731#issuecomment-292727516
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I submitted a PR to add a domain option to resolve this.  Unfortunately, there are still some a couple rough edges:
- all the certificates are sharing the same challenge directory, so all of the ACME configs are using root for the user, and using the group to read the key (see, e.g., [my config for prosody](https://github.com/edanaher/nixos-config/blob/master/services/prosody.nix#L7)).
- letsencrypt has [reasonable ratelimits](https://letsencrypt.org/docs/rate-limits/) that should suffice for any reasonable use (if you don't re-generate keys a couple times to make sure that service restarts are working), but it might not be a bad idea to call that out somewhere.

I don't think the latter is worth worrying about, but I'm curious if anyone has ideas for permissions on the challenge directory.  My thought is that nginx can only reasonably serve a single directory for the challenge for a domain, and so the two options are
- share a user for all the acme configurations and use groups to control reading the keys (my current solution)
- make the challenge directory world writable
The former is a bit icky, but the latter seems unsafe; then anyone with ssh access to the server could get certificates for any domain with ACME configured.  With the first solution, at least you can only steal a certificate if you have access to the group, which means pretty much either root or else exploiting the service, and in either case there's no real defense against reading the certificate.

Am I missing a better solution?
