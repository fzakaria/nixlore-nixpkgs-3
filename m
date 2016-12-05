From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: set CURL_CA_BUNDLE
Date: Mon, 05 Dec 2016 13:28:49 +0000
Message-ID: <20924.c264853861@nixpkgs.nixlore.dev>
In-Reply-To: <20924@nixpkgs.nixlore.dev>
References: <20924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20924#issuecomment-264853861
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems wrong to me. First, it hard-codes the use of `cacert` rather than using the system-wide certificates in `/etc/ssl/certs/ca-certificates.crt`. Second, using three environment variables for the exact same thing is ugly. It's better to make everything respect one environment variable (namely `SSL_CERT_FILE`).
