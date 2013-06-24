From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: add certificate package
Date: Mon, 24 Jun 2013 18:00:36 +0000
Message-ID: <659.c19924158@nixpkgs.nixlore.dev>
In-Reply-To: <659@nixpkgs.nixlore.dev>
References: <659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/659#issuecomment-19924158
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It strikes me as ad hoc to add a certificate bundle to curl. There are numerous packages that do HTTPS and therefore can use certificates, and we don't want to add a bundle separately to each. If anything, this should be added to the openssl package.

Alternatively, you can install the cacert package from Nixpkgs and set the $CURL_CA_BUNDLE environment variable.
