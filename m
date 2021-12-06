From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide more assistance for users to find SSL certificates (the "unable to get local issuer certificate" problem)
Date: Mon, 06 Dec 2021 19:16:47 +0000
Message-ID: <3382.c987102562@nixpkgs.nixlore.dev>
In-Reply-To: <3382@nixpkgs.nixlore.dev>
References: <3382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-987102562
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that curl reporting `unable to get local issuer certificate` can mean that the bundle was found, but something with the certificates still doesn't work. To distinguish, pass `CURL_CA_BUNDLE=/etc/ssl/certs/ca-bundle.crt` as an environment variable to `curl`. That path is appropriate for NixOS but I'm not sure how to find the correct path in other environments.
