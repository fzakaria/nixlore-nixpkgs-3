From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wget and curl do not have letsencrypt ca accessible.
Date: Sun, 11 Sep 2016 16:49:18 +0000
Message-ID: <18411.c246190271@nixpkgs.nixlore.dev>
In-Reply-To: <18411@nixpkgs.nixlore.dev>
References: <18411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18411#issuecomment-246190271
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Let's Encrypt Authority X3" is actually not in Mozilla's trust store (yet?) but the "ISRG Root X1" is. This is the parent organization running Let's Encrypt (Internet Security Research Group). That's why you have to provide the full chain to the ISRG root. Before that, Let's Encrypt was cross-signed by the "DST Root CA X3" (IdenTrust) which is an established Root CA.

I'm not sure, though, why this works in browsers. I can access the example site without problems in Chromium even though I don't have "Let's Encrypt Authority X3" in my trust store.

However, the behaviour of wget and curl (and openssl s_client for that matter) is the expected one and doesn't work on other distributions (Debian stretch/sid tested) either.

You have to provide an intermediate certificate, either for the DST or the ISRG root, see https://letsencrypt.org/certificates/:

> When configuring a web server, the server operator configures not only the end-entity certificate, but also a list of intermediates to help browsers verify that the end-entity certificate has a trust chain leading to a trusted root certificate. Almost all server operators will choose to serve a chain including the intermediate certificate with Subject “Let’s Encrypt Authority X3” and Issuer “DST Root CA X3.” The official Let’s Encrypt software will make this configuration seamlessly.

That's why I'm closing this issue. Feel free to reopen if you don't agree and have anything to add. Thanks.
