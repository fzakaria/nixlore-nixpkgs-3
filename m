From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/ethertypes missing
Date: Sun, 24 Mar 2019 11:05:44 +0000
Message-ID: <58200.c475948463@nixpkgs.nixlore.dev>
In-Reply-To: <58200@nixpkgs.nixlore.dev>
References: <58200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58200#issuecomment-475948463
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracing this a bit further shows that despite the source code of ebtables containing /etc/ethertypes as a string, the ebtables binary doesn't contain "/etc/ethertypes" when being strings-ed. The offending string is hardcoded inside libxtables.so.12 which comes from the iptables derivation.

/etc/ethertypes feels like /etc/protocols and /etc/services. Do we want to promote it to that level or do we want to fix the hardcoded path in iptables?
