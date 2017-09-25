From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Fix pullImage with sandboxing enabled
Date: Mon, 25 Sep 2017 15:52:33 +0000
Message-ID: <29777.c331925798@nixpkgs.nixlore.dev>
In-Reply-To: <29777@nixpkgs.nixlore.dev>
References: <29777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29777#issuecomment-331925798
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's true that that the `sha256` hash ensures we are getting the right file (modulo sha256 being broken).
However, TLS as used in HTTPS also provides confidentiality. By verifying the server certificate, we can ensure we are talking to the server we meant to talk to and not a man-in-the-middle (MITM). This also prevents leaking the URLs we are requesting to any MITM.

We should respect our users' privacy; happy to help get your certificates working inside the sandbox.

See also #4107 and #26273.
