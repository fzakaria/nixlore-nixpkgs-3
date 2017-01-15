From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] DHCPv6 improvements
Date: Sun, 15 Jan 2017 12:45:14 +0000
Message-ID: <21882.c272692965@nixpkgs.nixlore.dev>
In-Reply-To: <21882@nixpkgs.nixlore.dev>
References: <21882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21882#issuecomment-272692965
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I agree that this shouldn't be a security issue. The rule strict enough so only packets from hosts in the same broadcast domain will be accepted (link-local addresses). And the allowed destination port is reserved for `dhcpv6-client` only and is restriced to UDP. It's the job of the DHCPv6 client to listen to the correct interface or check for plausible responses.
