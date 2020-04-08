From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several issues in ACME certificates
Date: Wed, 08 Apr 2020 17:03:36 +0000
Message-ID: <84633.c611076794@nixpkgs.nixlore.dev>
In-Reply-To: <84633@nixpkgs.nixlore.dev>
References: <84633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84633#issuecomment-611076794
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lego client should definitely not be run as root, that's a huge attack surface that has no need for elevated privileges beyond reading and writing out certificates.

Currently if you're using the nginx module with HTTP-01 challenges the certificates are owned as `nginx:nginx` and lego runs as `nginx`; I personally think it would be best to run as an `acme` account with corresponding group, have the certificates owned by `acme:acme`, turn on `allowKeysForGroup` by default, and put `nginx` in the `acme` group, to reduce the privilege it runs with further and take away nginx's write access to the certificates.
