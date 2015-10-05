From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: adopt mozilla's SSL configuration recommendation
Date: Mon, 05 Oct 2015 14:14:41 +0000
Message-ID: <10231.c145542328@nixpkgs.nixlore.dev>
In-Reply-To: <10231@nixpkgs.nixlore.dev>
References: <10231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10231#issuecomment-145542328
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should give us Grade A but I'm not setup to test the changes on my server (it's using 15.09) (I was hoping to get it merged and re-do the test after that).

My server is also using SNI which limits browser compatibility but you can see the current grade here: https://www.ssllabs.com/ssltest/analyze.html?d=food-and-nutrition-conference.uk

There is only one improvement left to do in my opinion, OCSP stapling. OCSP is a mechanism to allow browsers to check with the upstream provider if the certificate is still valid. OCSP stapling allows to bundle a time-limited response from the upstream provider with the SSL handshake. This doesn't improve security but helps lower the client connection latency.

Other than that there are HSTS and HPKP HTTP headers who guide the browser.

HSTS tells the browser to always use SSL for the given website for a "expiry" amount of time, which helps mitigate SSL stripping MITM attacks. I don't believe that this behaviour is universally desirable and might be better handled on the application level.

HPKP tells the browser to pin the CA of the domain, this also mitigates MITM attacks where the attacker managed to get a certificate from another CA. It seems nice to have but it also means that it's harder to switch CA and the user has to be aware of that. The setup also seems somewhat complicated, I haven't investigated it thoroughly yet.

Enabling HTTP2/0 when SSL is available might also be a nice touch.
