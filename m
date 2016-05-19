From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: added option `security.acme.preliminarySelfsigned`
Date: Thu, 19 May 2016 20:38:44 +0000
Message-ID: <15562.c220445163@nixpkgs.nixlore.dev>
In-Reply-To: <15562@nixpkgs.nixlore.dev>
References: <15562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15562#issuecomment-220445163
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we try to remove the nginx specific parts on this?
I'd rename `enableNginxIntegration` to something like `preliminarySelfsigned`.
Remove the reload nginx command from PostStop and. In my opinion the nginx service should watch for file changes of the certificate and execute reload accordingly, this way it will also automatically pickup a change when the timer renews the certificate.

Will the initial ACME certificate-request be triggered automatically when nginx is started? Or will it wait until the timer is fired the first time?

The dependency could be made configurable so a user can pass in "nginx.service" or "httpd.service" which is then used for the fake-cert-service.(WantedBy,Before).
