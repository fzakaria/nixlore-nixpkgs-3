From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: Set cabundle in configure. Closes #3382
Date: Tue, 20 Jan 2015 14:07:35 +0000
Message-ID: <3384.c70657861@nixpkgs.nixlore.dev>
In-Reply-To: <3384@nixpkgs.nixlore.dev>
References: <3384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3384#issuecomment-70657861
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't think so. Certificates are really runtime configuration data to be taken from /etc. If we want a static fallback certificate bundle at all, it should be done in OpenSSL, not curl (so that all OpenSSL-based applications benefit).
