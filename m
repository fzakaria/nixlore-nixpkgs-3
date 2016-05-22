From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: added option `security.acme.preliminarySelfsigned`
Date: Sun, 22 May 2016 19:50:20 +0000
Message-ID: <15562.c220852258@nixpkgs.nixlore.dev>
In-Reply-To: <15562@nixpkgs.nixlore.dev>
References: <15562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15562#issuecomment-220852258
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda I've integrated your suggestions including using `PermissionsStartOnly`. It seemed fitting as the original ACME services uses that as well.

The documentation now includes examples on how to use `security.acme.preliminarySelfsigned` with Nginx.

I still would like there to be some kind of simple way to make Nginx (or Apache) work without needing to copy example-configuration from the documentation though and doesn't need manually reloading when a certificate is retrieved. I'm not sure how to circumvent the additional configuration (https://github.com/NixOS/nixpkgs/pull/15562/commits/dc9df2edd795608e2f2c7bb91d53d9af8731357e#diff-274688051d2bd6a6ce3edb7a8eae6148R90). An extra option in the ACME modules with `dependingServices` could be added, but it still seems hacky.
Additionally, Nginx needs to be automatically reloaded when the certificates change. Maybe systemd.path files can be added that watch the certificate files and can reload Nginx (and others) when those change. A separate PR is probably better to handle this issue.
